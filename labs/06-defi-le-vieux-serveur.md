# Lab 6 : Défi : le vieux serveur

<img src="../images/lab-6.webp" width="180" alt="">

Tu reprends l’annuaire d’un collègue parti. Personne ne sait comment il est réglé. Trouve les défauts, corrige-les, et ne casse pas les imprimantes.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-6/)

Durée : 60 min

## 1. Installer la vieille configuration

1. Lance :
   ```
   ./labo ldap abimer
   ```

**Tu dois obtenir :** « La vieille configuration est en place. »

<details><summary>Indice</summary>

Cette commande efface le travail des labs précédents. Le chiffrement n’est plus actif : enlève `-ZZ`.

</details>

## 2. Faire l’état des lieux

1. Que voit un inconnu, sans se connecter ?
2. Que voit Nadia sur la fiche d’Awa ? Son mot de passe est `nadia-labo`.
3. Que peut faire le compte `cn=imprimantes,ou=services`, mot de passe `imprimantes-labo` ?
4. Les mots de passe sont-ils tous des empreintes ?

**Tu dois obtenir :** Une liste d’au moins quatre défauts, écrite avant de toucher à quoi que ce soit.

<details><summary>Indice</summary>

Sans se connecter : `ldapsearch -x -LLL uid=awa`. Pour voir ce qui est stocké : `slapcat -f slapd.conf`. Une valeur après `::` est codée : passe-la dans `base64 -d`.

</details>

## 3. Corriger les droits

1. Les imprimantes ont besoin des noms et des mails des personnes. Rien d’autre.
2. Un inconnu ne doit rien lire. Personne ne doit lire les mots de passe.

**Tu dois obtenir :** `./labo ldap recharger` ne signale aucune erreur.

<details><summary>Indice</summary>

Repars de la règle du lab 3 et de la première règle de `ldap/modele/slapd.conf`.

</details>

## 4. Corriger les mots de passe

1. Remets une empreinte partout où le mot de passe était en clair.
2. Celui d’Elias a pu être lu : change-le. Celui des imprimantes garde sa valeur pour l’instant.

**Tu dois obtenir :** `slapcat` ne montre plus que des empreintes.

<details><summary>Indice</summary>

```
ldappasswd -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -s NOUVEAU uid=elias,ou=personnes,dc=atelier,dc=example
```

</details>

## 5. Écrire la note

1. En cinq lignes : ce qui était ouvert, depuis quand, qui a pu en profiter, ce que tu as corrigé, et ce qui reste à faire.

**Tu dois obtenir :** La note dit aussi que le mot de passe des imprimantes doit changer, avec une date.

## Vérifie ton travail

```bash
./labo ldap 6
```

## Et après ?

<details><summary>Pourquoi ne pas changer tout de suite le mot de passe des imprimantes ?</summary>

Il est écrit dans chaque imprimante. Sans préparation, plus personne ne scanne vers un mail. On planifie, on prévient, puis on change.

</details>

<details><summary>Comment éviter que ça recommence ?</summary>

La configuration va dans un dépôt Git, relue à deux. Et on contrôle régulièrement de l’extérieur ce qu’un inconnu peut lire.

</details>

[Tous les labs](README.md)
