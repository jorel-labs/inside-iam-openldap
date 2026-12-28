# Lab 2 : Ajouter et modifier

<img src="../images/lab-2.webp" width="180" alt="">

Lina arrive aux Achats, et Omar passe au Support.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-2/)

Durée : 30 min. Avant : Lab 1

## 1. Préparer le mot de passe

1. Dans l’atelier :
   ```
   slappasswd -s lina-labo
   ```

**Tu dois obtenir :** Une ligne qui commence par `{SSHA}`.

<details><summary>Bon à savoir, ou si ça bloque</summary>

C’est une empreinte : l’annuaire peut vérifier le mot de passe sans le garder en clair.

</details>

## 2. Écrire la fiche

1. Crée le fichier `ldap/travail/lina.ldif`, et colle ton empreinte à la dernière ligne :
   ```
   dn: uid=lina,ou=personnes,dc=atelier,dc=example
   objectClass: inetOrgPerson
   uid: lina
   cn: Lina Exemple
   givenName: Lina
   sn: Exemple
   departmentNumber: Achats
   mail: lina@atelier.example
   userPassword: COLLE-TON-EMPREINTE
   ```
2. Dans l’atelier :
   ```
   ldapadd -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -f lina.ldif
   ```

**Tu dois obtenir :** « adding new entry ».

<details><summary>Bon à savoir, ou si ça bloque</summary>

Ce format s’appelle LDIF. Une ligne vide sépare deux fiches.

</details>

## 3. Écrire les changements

1. Crée `ldap/travail/changements.ldif` :
   ```
   dn: cn=achats,ou=groupes,dc=atelier,dc=example
   changetype: modify
   add: member
   member: uid=lina,ou=personnes,dc=atelier,dc=example
   
   dn: uid=omar,ou=personnes,dc=atelier,dc=example
   changetype: modify
   replace: departmentNumber
   departmentNumber: Support
   ```
2. Lance :
   ```
   ldapmodify -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -f changements.ldif
   ```

**Tu dois obtenir :** Deux fois « modifying entry ».

<details><summary>Bon à savoir, ou si ça bloque</summary>

`add` ajoute une valeur aux autres. `replace` efface toutes les anciennes. Avec `replace: member` sur un groupe, tu viderais le groupe.

</details>

## 4. Entrer comme Lina

1. Lance :
   ```
   ldapwhoami -x -D uid=lina,ou=personnes,dc=atelier,dc=example -w lina-labo
   ```

**Tu dois obtenir :** Le serveur répond avec l’adresse de Lina.

<details><summary>Bon à savoir, ou si ça bloque</summary>

« Invalid credentials » : l’empreinte est mal collée, ou coupée sur deux lignes.

</details>

## Vérifie ton travail

```bash
./labo ldap 2
```

## Explique-le avec tes mots

<details><summary>Omar est passé au Support. Qu’as-tu oublié ?</summary>

Ses groupes. Il est toujours dans `achats`, avec les droits qui vont avec. Changer le service sur la fiche ne change aucun droit : c’est le travail d’un outil comme midPoint, dans les [labs IGA](https://jorel-labs.github.io/inside-iam-midpoint/).

</details>

[Tous les labs](README.md) · [Lab suivant](03-limiter-le-compte-d-une-appli.md)
