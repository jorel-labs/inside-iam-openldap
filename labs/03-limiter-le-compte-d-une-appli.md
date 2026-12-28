# Lab 3 : Limiter le compte d’une appli

<img src="../images/lab-3.webp" width="180" alt="">

L’appli Achats doit lire les noms et les mails. Elle demande un compte. Tu lui donnes cela, et rien de plus.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-3/)

Durée : 35 min. Avant : Lab 2

## 1. Créer le compte de l’appli

1. Avec `slappasswd -s lecture-achats`, prépare l’empreinte.
2. Crée `ldap/travail/appli.ldif` :
   ```
   dn: cn=appli-achats,ou=services,dc=atelier,dc=example
   objectClass: organizationalRole
   objectClass: simpleSecurityObject
   cn: appli-achats
   userPassword: COLLE-TON-EMPREINTE
   ```
3. Lance :
   ```
   ldapadd -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -f appli.ldif
   ```

**Tu dois obtenir :** Le compte existe.

## 2. Voir ce qu’il peut lire

1. Lance :
   ```
   ldapsearch -x -D cn=appli-achats,ou=services,dc=atelier,dc=example -w lecture-achats -LLL uid=awa
   ```

**Tu dois obtenir :** L’appli voit le téléphone et le matricule. C’est trop.

## 3. Écrire la règle

1. Ouvre `ldap/travail/slapd.conf`. À la place du commentaire « Lab 3 », mets :
   ```
   access to dn.subtree="ou=personnes,dc=atelier,dc=example" attrs=entry,objectClass,uid,cn,mail
     by dn.exact="cn=appli-achats,ou=services,dc=atelier,dc=example" read
     by * break
   access to *
     by dn.exact="cn=appli-achats,ou=services,dc=atelier,dc=example" none
     by * break
   ```
2. Dans l’autre terminal :
   ```
   ./labo ldap recharger
   ```

**Tu dois obtenir :** « Configuration rechargée. »

<details><summary>Bon à savoir, ou si ça bloque</summary>

La première règle ouvre quatre informations. La seconde ferme tout le reste à l’appli. `break` veut dire « pour les autres, continue à lire les règles ». Les espaces en début de ligne comptent. En cas d’erreur, l’ancienne configuration reste en place.

</details>

## 4. Regarder à nouveau

1. Relance la recherche de l’étape 2.

**Tu dois obtenir :** Il ne reste que le nom, l’identifiant et le mail.

## Vérifie ton travail

```bash
./labo ldap 3
```

## Explique-le avec tes mots

<details><summary>Pourquoi ne pas donner le compte administrateur à l’appli, comme le demande souvent l’éditeur ?</summary>

Si l’appli est piratée, son mot de passe ouvre tout l’annuaire. Avec un compte limité, le voleur obtient une liste de noms.

</details>

<details><summary>Où cette règle existe-t-elle dans Active Directory ?</summary>

Dans les permissions déléguées sur les unités d’organisation. Par défaut, un compte AD ordinaire lit déjà une grande partie de l’annuaire.

</details>

[Tous les labs](README.md) · [Lab suivant](04-chiffrer-les-echanges.md)
