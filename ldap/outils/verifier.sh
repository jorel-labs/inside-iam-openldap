#!/bin/bash
# Vérifications des labs OpenLDAP : ./labo ldap 1 à 6
B=dc=atelier,dc=example; H=ldap://annuaire-atelier; T=/ldap/travail; rate=0
[ -f $T/tls/autorite.pem ] && export LDAPTLS_CACERT=$T/tls/autorite.pem
# essaie d'abord avec chiffrement si le lab 4 est fait
Z=; ldapwhoami -x -ZZ -H $H >/dev/null 2>&1 && Z=-ZZ
[ -n "$Z" ] || { ldapsearch -x -ZZ -H $H -b "" -s base >/dev/null 2>&1; }
racine() { "$1" -x $Z -H $H -D "cn=admin,$B" -w atelier-labo "${@:2}" 2>/dev/null; }
comme() { ldapsearch -x $Z -LLL -o ldif-wrap=no -H $H -D "$1" -w "$2" "${@:3}" 2>/dev/null; }
entre() { ldapwhoami -x $Z -H $H -D "$1" -w "$2" >/dev/null 2>&1; }
lit() { racine ldapsearch -LLL -o ldif-wrap=no -b "$@"; }
p() { if eval "$2" >/dev/null 2>&1; then echo "  [x] $1"; else echo "  [ ] $1"; [ -n "$3" ] && echo "        Piste : $3"; rate=$((rate+1)); fi; }
P="ou=personnes,$B"; G="ou=groupes,$B"; S="ou=services,$B"
case "$1" in
1)
  bon=$(lit "$P" '(&(departmentNumber=Compta)(!(mail=*)))' uid | grep -c '^uid:')
  p "Tu as donné une réponse" "[ -n '$2' ]" "./labo ldap 1 NOMBRE"
  p "Le nombre de personnes de la Compta sans adresse mail est juste" "[ '$2' = '$bon' ]" "combine deux conditions avec & et une négation avec !" ;;
2)
  p "Lina existe" "lit 'uid=lina,$P' uid | grep -q lina" "ldapadd avec ton fichier LDIF"
  p "Elle travaille aux Achats" "lit 'uid=lina,$P' departmentNumber | grep -q Achats"
  p "Elle peut se connecter avec le mot de passe lina-labo" "entre 'uid=lina,$P' lina-labo" "vérifie la ligne userPassword"
  p "Son mot de passe n'est pas écrit en clair" "slapcat -f $T/slapd.conf -a '(uid=lina)' | grep '^userPassword::' | cut -d' ' -f2 | base64 -d | grep -q '^{SSHA}'" "slappasswd -s lina-labo donne la valeur à coller"
  p "Elle est dans le groupe achats" "lit 'uid=lina,$P' memberOf | grep -q 'cn=achats'" "ldapmodify, add: member, sur cn=achats"
  p "Omar est passé au Support, et Hugo est toujours là" "lit 'uid=omar,$P' departmentNumber | grep -q Support && lit 'uid=hugo,$P' uid | grep -q hugo" ;;
3)
  A="cn=appli-achats,$S"; M=lecture-achats
  p "Le compte de l'appli existe et peut entrer" "entre '$A' $M" "cn=appli-achats dans ou=services, mot de passe lecture-achats"
  p "Il lit les noms et les mails" "comme '$A' $M -b 'uid=awa,$P' cn mail | grep -q '^mail:'"
  p "Il ne voit ni téléphone ni matricule" "comme '$A' $M -b 'uid=awa,$P' cn telephoneNumber employeeNumber | grep -q '^cn:' && ! comme '$A' $M -b 'uid=awa,$P' cn telephoneNumber employeeNumber | grep -qE '^(telephoneNumber|employeeNumber):'" "la règle se met avant « access to * », et finit par none pour ce compte"
  p "Il ne voit pas les groupes" "entre '$A' $M && ! comme '$A' $M -b 'cn=compta,$G' cn | grep -q '^cn:'"
  p "Il ne peut rien modifier" "entre '$A' $M && ! printf 'dn: uid=awa,$P\nchangetype: modify\nreplace: mail\nmail: x@x.example\n' | ldapmodify -x $Z -H $H -D '$A' -w $M"
  p "Awa lit toujours l'annuaire" "comme 'uid=awa,$P' awa-labo -b 'uid=karim,$P' telephoneNumber | grep -q '^telephoneNumber:'" "garde la règle « access to * by users read »" ;;
4)
  p "Le serveur accepte une connexion chiffrée" "[ -n '$Z' ]" "certificat, clé et autorité dans slapd.conf, puis ./labo ldap recharger"
  p "Le certificat est vérifié avec ton autorité" "[ -n '$Z' ] && ldapwhoami -x -ZZ -H $H -D 'uid=awa,$P' -w awa-labo" "le certificat doit porter le nom annuaire-atelier"
  p "Un mot de passe envoyé sans chiffrement est refusé" "! ldapwhoami -x -H $H -D 'uid=awa,$P' -w awa-labo && ldapwhoami -x -H $H -D 'uid=awa,$P' -w awa-labo 2>&1 | grep -qi confidentiality" "security simple_bind=128"
  p "La clé privée n'est lisible que par son propriétaire" "[ \"\$(stat -c %a $T/tls/serveur.cle)\" = 600 ]" "chmod 600" ;;
5)
  p "La politique existe" "lit 'cn=politique,$S' pwdMaxFailure | grep -q '^pwdMaxFailure: 5'" "cn=politique dans ou=services, pwdMaxFailure: 5"
  # essai réel sur un compte jetable
  racine ldapdelete "uid=essai,$P"; printf "dn: uid=essai,$P\nobjectClass: inetOrgPerson\nuid: essai\ncn: Essai\nsn: Essai\nuserPassword: Depart-Labo-2027\n" | racine ldapadd >/dev/null
  E="uid=essai,$P"
  p "Un mot de passe trop court est refusé" "ldappasswd -x $Z -H $H -D '$E' -w Depart-Labo-2027 -s court '$E' 2>&1 | grep -qiE 'constraint|quality|short'" "pwdMinLength: 12 et pwdCheckQuality: 2"
  p "Un mot de passe assez long est accepté" "ldappasswd -x $Z -H $H -D '$E' -w Depart-Labo-2027 -s Plus-Long-Labo-2027 '$E'"
  for i in 1 2 3 4 5; do entre "$E" mauvais; done
  p "Après cinq erreurs, même le bon mot de passe est refusé" "! entre '$E' Plus-Long-Labo-2027" "pwdLockout: TRUE"
  p "Les autres comptes marchent toujours" "entre 'uid=awa,$P' awa-labo"
  racine ldapdelete "uid=essai,$P" ;;
6)
  I="cn=imprimantes,$S"; IM=imprimantes-labo
  p "Le lab est installé" "lit '$I' cn | grep -q imprimantes" "./labo ldap abimer"
  p "Un inconnu ne lit plus rien" "! ldapsearch -x $Z -LLL -H $H -b '$P' uid | grep -q '^uid:'"
  p "Personne ne lit les mots de passe des autres" "! comme 'uid=nadia,$P' nadia-labo -b 'uid=awa,$P' userPassword | grep -q '^userPassword'"
  p "Les imprimantes lisent les noms et les mails" "comme '$I' $IM -b 'uid=awa,$P' cn mail | grep -q '^mail:'"
  p "Elles ne peuvent rien modifier" "entre '$I' $IM && ! printf 'dn: cn=informatique,$G\nchangetype: modify\nreplace: description\ndescription: x\n' | ldapmodify -x $Z -H $H -D '$I' -w $IM"
  p "Aucun mot de passe n'est stocké en clair" "! slapcat -f $T/slapd.conf | grep '^userPassword::' | cut -d' ' -f2 | while read x; do echo \"\$x\" | base64 -d; echo; done | grep -v '^\$' | grep -qv '^{SSHA}'" "slapcat montre les valeurs, et ldappasswd en pose une nouvelle, hachée"
  p "Elias peut encore se connecter, avec un nouveau mot de passe" "lit 'uid=elias,$P' uid | grep -q elias && ! entre 'uid=elias,$P' elias-labo" "l'ancien a pu être lu : il faut le changer" ;;
*) echo "Choisis un lab : 1 à 6"; exit 1 ;;
esac
if [ $rate = 0 ]; then echo "RÉUSSI : lab $1 terminé."; else echo "PAS ENCORE : $rate point(s) à revoir."; exit 1; fi
