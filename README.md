# OpenLDAP

![Six grands tiroirs de fiches. Chaque lab terminé en ouvre un.](images/piece.webp)

6 labs guidés sur l’annuaire : chercher, modifier, limiter une appli, chiffrer, bloquer les essais de mots de passe, puis réparer une vieille configuration.

[![Ouvrir dans GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/jorel-labs/inside-iam-openldap)

**[Suivre les labs sur le site](https://jorel-labs.github.io/inside-iam/ldap/)**, avec les cases à cocher, le chronomètre et l’attestation.

## Démarrer

1. Clique sur le bouton **Open in GitHub Codespaces**, puis attends que le terminal soit prêt.
2. Lance la commande ci-dessous. Compte une minute.
3. Ouvre le premier lab.

```bash
./labo ldap demarrer
```

## Ce que tu vas faire marcher

1. **Une appli** cherche la fiche d’Awa.
2. **Son compte** limite ce qu’elle peut lire.
3. **L’annuaire** trouve la fiche et répond.
4. **Le journal** garde la trace de la question.

## Tes accès

| Où | Identifiant ou commande | Mot de passe |
|---|---|---|
| Atelier, au terminal | `./labo ldap terminal` |  |

Tout est fictif : les personnes, l’entreprise et les mots de passe.

## Les 6 labs

| | Lab | Durée | Ce que tu y fais |
|---|---|---|---|
| 0 | [Préparer l’atelier](labs/00-preparer-l-atelier.md) | 10 min | Démarrer un petit annuaire rien que pour toi, et apprendre à lire une adresse LDAP. |
| 1 | [Chercher dans l’annuaire](labs/01-chercher-dans-l-annuaire.md) | 25 min | Le support te demande qui n’a pas d’adresse mail à la compta. Tu réponds avec une seule commande. |
| 2 | [Ajouter et modifier](labs/02-ajouter-et-modifier.md) | 30 min | Lina arrive aux Achats, et Omar passe au Support. |
| 3 | [Limiter le compte d’une appli](labs/03-limiter-le-compte-d-une-appli.md) | 35 min | L’appli Achats doit lire les noms et les mails. Elle demande un compte. Tu lui donnes cela, et rien de plus. |
| 4 | [Chiffrer les échanges](labs/04-chiffrer-les-echanges.md) | 40 min | Aujourd’hui, les mots de passe passent en clair sur le réseau. Tu crées un certificat et tu refuses les connexions non chiffrées. |
| 5 | [Bloquer les essais de mots de passe](labs/05-bloquer-les-essais-de-mots-de-passe.md) | 30 min | Un robot peut essayer des milliers de mots de passe. Tu fixes une longueur minimale et un blocage après cinq erreurs. |
| 6 | [Défi : le vieux serveur](labs/06-defi-le-vieux-serveur.md) | 1 h | Tu reprends l’annuaire d’un collègue parti. Personne ne sait comment il est réglé. Trouve les défauts, corrige-les, et ne casse pas les imprimantes. |

Fais-les dans l’ordre : chacun utilise ce que tu as construit avant. Une commande vérifie ton travail à la fin de chaque lab.

## À la fin, tu sauras

- Chercher et modifier des fiches
- Limiter les droits du compte d’une appli
- Chiffrer les échanges et bloquer les essais
- Réparer la configuration d’un vieux serveur

## Arrêter et recommencer

- `./labo arreter` éteint le labo. Arrête aussi le Codespace pour garder ton quota.
- `./labo reparer` relance ce qui bloque.
- `./labo zero` remet tout à neuf et efface tes réglages.

Les autres parcours : https://jorel-labs.github.io/inside-iam/

© Jorel. Licence [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/deed.fr) : partage avec le lien, sans vendre ni publier une version modifiée.
