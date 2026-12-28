# Lab 0 : Préparer l’atelier

Démarrer un petit annuaire rien que pour toi, et apprendre à lire une adresse LDAP.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-0/)

Durée : 10 min

## 1. Démarrer

1. Sur la page de ce dépôt : bouton vert **Code**, onglet **Codespaces**, **Create codespace on main**. Attends que le terminal soit prêt.
2. Dans le terminal :
   ```
   ./labo ldap demarrer
   ```

**Tu dois obtenir :** « Annuaire de l’atelier prêt ».

<details><summary>Bon à savoir, ou si ça bloque</summary>

Cet annuaire est séparé de celui des autres labs : tu ne casseras rien ailleurs. Pour tout recommencer : `./labo ldap neuf`.

</details>

## 2. Entrer dans l’atelier

1. Lance :
   ```
   ./labo ldap terminal
   ```

**Tu dois obtenir :** L’invite de commande change. Tu es sur le serveur de l’annuaire.

<details><summary>Bon à savoir, ou si ça bloque</summary>

Garde deux terminaux ouverts : celui-ci pour les commandes `ldap…`, l’autre pour `./labo`. `exit` te fait sortir.

</details>

## 3. Lire une adresse

1. Lis cette adresse de droite à gauche :
   ```
   uid=awa,ou=personnes,dc=atelier,dc=example
   ```
2. `dc=atelier,dc=example` : l’entreprise.
3. `ou=personnes` : le rayon des personnes.
4. `uid=awa` : la fiche d’Awa.

**Tu dois obtenir :** Tu sais dire où se trouve un groupe : dans `ou=groupes`.

<details><summary>Bon à savoir, ou si ça bloque</summary>

Cette adresse complète s’appelle un DN, pour « distinguished name ».

</details>

## Explique-le avec tes mots

<details><summary>À quoi sert encore un annuaire en 2027 ?</summary>

Beaucoup d’applis internes, de serveurs Linux, de VPN et d’imprimantes vérifient toujours les comptes en LDAP. Et Active Directory, présent dans la plupart des entreprises, parle LDAP.

</details>

[Tous les labs](README.md) · [Lab suivant](01-chercher-dans-l-annuaire.md)
