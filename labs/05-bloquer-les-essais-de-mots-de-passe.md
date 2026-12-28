# Lab 5 : Bloquer les essais de mots de passe

<img src="../images/lab-5.webp" width="180" alt="">

Un robot peut essayer des milliers de mots de passe. Tu fixes une longueur minimale et un blocage après cinq erreurs.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-5/)

Durée : 30 min. Avant : Lab 4

## 1. Écrire la politique

1. Crée `ldap/travail/politique.ldif` :
   ```
   dn: cn=politique,ou=services,dc=atelier,dc=example
   objectClass: device
   objectClass: pwdPolicy
   cn: politique
   pwdAttribute: userPassword
   pwdMinLength: 12
   pwdCheckQuality: 2
   pwdMaxFailure: 5
   pwdLockout: TRUE
   pwdLockoutDuration: 900
   pwdFailureCountInterval: 600
   ```
2. Lance :
   ```
   ldapadd -ZZ -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -f politique.ldif
   ```

**Tu dois obtenir :** « adding new entry ».

<details><summary>Bon à savoir, ou si ça bloque</summary>

Cinq erreurs en dix minutes bloquent le compte pendant quinze minutes.

</details>

## 2. L’activer

1. Tout en bas de `ldap/travail/slapd.conf` :
   ```
   overlay ppolicy
   ppolicy_default "cn=politique,ou=services,dc=atelier,dc=example"
   ppolicy_hash_cleartext
   ```
2. Lance :
   ```
   ./labo ldap recharger
   ```

**Tu dois obtenir :** « Configuration rechargée. »

<details><summary>Bon à savoir, ou si ça bloque</summary>

La dernière ligne transforme en empreinte tout mot de passe reçu en clair.

</details>

## 3. Bloquer Hugo

1. Dans l’atelier, lance six fois :
   ```
   ldapwhoami -x -ZZ -D uid=hugo,ou=personnes,dc=atelier,dc=example -w faux
   ```
2. Puis avec le bon mot de passe, `hugo-labo`.

**Tu dois obtenir :** Même le bon mot de passe est refusé, avec le même message.

<details><summary>Bon à savoir, ou si ça bloque</summary>

Le serveur ne dit pas que le compte est bloqué, pour ne rien apprendre à un attaquant. Le support, lui, doit savoir le vérifier.

</details>

## 4. Débloquer Hugo

1. Regarde la date du blocage :
   ```
   ldapsearch -ZZ -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -LLL uid=hugo pwdAccountLockedTime
   ```
2. Crée `ldap/travail/debloquer.ldif` :
   ```
   dn: uid=hugo,ou=personnes,dc=atelier,dc=example
   changetype: modify
   delete: pwdAccountLockedTime
   ```
3. Lance :
   ```
   ldapmodify -ZZ -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -f debloquer.ldif
   ```

**Tu dois obtenir :** Hugo peut entrer avec `hugo-labo`.

<details><summary>Bon à savoir, ou si ça bloque</summary>

Avant de débloquer, demande-toi d’où venaient les erreurs. Un téléphone qui garde un vieux mot de passe est la cause la plus courante.

</details>

## Vérifie ton travail

```bash
./labo ldap 5
```

## Explique-le avec tes mots

<details><summary>Le blocage peut-il servir à un attaquant ?</summary>

Oui : il lui suffit de se tromper cinq fois sur chaque compte pour bloquer toute l’entreprise. D’où un blocage court, une surveillance, et la MFA devant les accès exposés.

</details>

<details><summary>Un attaquant essaie un seul mot de passe sur chaque compte. La politique le voit-elle ?</summary>

Non, aucun compte n’atteint cinq erreurs. Il faut regarder l’ensemble : c’est le sujet d’un [lab d’enquête](https://jorel-labs.github.io/inside-iam-enquetes/).

</details>

[Tous les labs](README.md) · [Lab suivant](06-defi-le-vieux-serveur.md)
