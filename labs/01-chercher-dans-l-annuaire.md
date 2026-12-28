# Lab 1 : Chercher dans l’annuaire

<img src="../images/lab-1.webp" width="180" alt="">

Le support te demande qui n’a pas d’adresse mail à la compta. Tu réponds avec une seule commande.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-1/)

Durée : 25 min

## 1. Voir une fiche

1. Dans l’atelier :
   ```
   ldapsearch -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -LLL uid=awa
   ```

**Tu dois obtenir :** La fiche d’Awa, avec son service, son téléphone et ses groupes.

<details><summary>Bon à savoir, ou si ça bloque</summary>

`-D` dit qui tu es, `-w` donne ton mot de passe et `-LLL` enlève les commentaires. Au bout, le filtre.

</details>

## 2. Choisir les informations

1. Lance :
   ```
   ldapsearch -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -LLL departmentNumber=Compta cn mail
   ```

**Tu dois obtenir :** Cinq personnes, avec leur nom, et leur mail quand il existe.

## 3. Combiner des conditions

1. Le **et** se met devant :
   ```
   ldapsearch -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -LLL "(&(departmentNumber=Compta)(mail=*))" cn
   ```
2. `mail=*` veut dire « a une adresse ». Le **non** s’écrit `!`, comme dans `(!(mail=*))`.

**Tu dois obtenir :** Seulement les personnes de la Compta qui ont une adresse.

## 4. Répondre au support

1. Écris le filtre qui trouve les personnes de la Compta **sans** adresse.
2. Compte-les, puis donne ta réponse dans l’autre terminal, à la place de NOMBRE :
   ```
   ./labo ldap 1 NOMBRE
   ```

**Tu dois obtenir :** RÉUSSI.

<details><summary>Bon à savoir, ou si ça bloque</summary>

Le filtre complet : `(&(departmentNumber=Compta)(!(mail=*)))`

</details>

## 5. Trouver les membres d’un groupe

1. Lance :
   ```
   ldapsearch -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -LLL cn=validation-paiements member
   ```
2. Puis dans l’autre sens :
   ```
   ldapsearch -x -D cn=admin,dc=atelier,dc=example -w atelier-labo -LLL uid=victor memberOf
   ```

**Tu dois obtenir :** Le groupe liste ses membres, et Victor liste ses groupes.

<details><summary>Bon à savoir, ou si ça bloque</summary>

`memberOf` est tenu à jour par le serveur. On modifie le groupe, jamais la personne.

</details>

## Vérifie ton travail

```bash
./labo ldap 1 NOMBRE
```

## Explique-le avec tes mots

<details><summary>Pourquoi tester un filtre au terminal avant de le mettre dans une appli ?</summary>

Un filtre trop large donne l’accès à tout le monde, et l’appli ne le dira pas. Ici, tu vois tout de suite qui est concerné.

</details>

[Tous les labs](README.md) · [Lab suivant](02-ajouter-et-modifier.md)
