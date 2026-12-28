# Lab 4 : Chiffrer les échanges

<img src="../images/lab-4.webp" width="180" alt="">

Aujourd’hui, les mots de passe passent en clair sur le réseau. Tu crées un certificat et tu refuses les connexions non chiffrées.

[Faire ce lab sur le site, avec les cases à cocher](https://jorel-labs.github.io/inside-iam-openldap/lab-4/)

Durée : 40 min. Avant : Lab 3

## 1. Créer une autorité

1. Dans l’atelier :
   ```
   cd tls
   ```
2. Lance :
   ```
   openssl req -x509 -newkey rsa:2048 -nodes -days 30 -subj "/CN=Autorite de l'atelier" -keyout autorite.cle -out autorite.pem
   ```

**Tu dois obtenir :** Deux fichiers : la clé, à garder secrète, et le certificat, à distribuer.

## 2. Créer le certificat du serveur

1. Lance :
   ```
   openssl req -newkey rsa:2048 -nodes -subj "/CN=annuaire-atelier" -addext "subjectAltName=DNS:annuaire-atelier" -keyout serveur.cle -out serveur.csr
   ```
2. Lance :
   ```
   openssl x509 -req -in serveur.csr -CA autorite.pem -CAkey autorite.cle -days 30 -copy_extensions copy -out serveur.pem
   ```
3. Lance :
   ```
   chmod 600 *.cle; cd ..
   ```

**Tu dois obtenir :** `subject=CN = annuaire-atelier`

<details><summary>Bon à savoir, ou si ça bloque</summary>

Le nom du certificat doit être exactement celui que les applis utilisent pour joindre le serveur.

</details>

## 3. Régler le serveur

1. Dans `ldap/travail/slapd.conf`, à la place du commentaire « Lab 4 » :
   ```
   TLSCACertificateFile /ldap/travail/tls/autorite.pem
   TLSCertificateFile /ldap/travail/tls/serveur.pem
   TLSCertificateKeyFile /ldap/travail/tls/serveur.cle
   security simple_bind=128
   ```
2. Lance :
   ```
   ./labo ldap recharger
   ```

**Tu dois obtenir :** « Configuration rechargée. »

<details><summary>Bon à savoir, ou si ça bloque</summary>

La dernière ligne refuse tout mot de passe envoyé sans chiffrement solide.

</details>

## 4. Comparer

1. Sans chiffrement :
   ```
   ldapwhoami -x -D uid=awa,ou=personnes,dc=atelier,dc=example -w awa-labo
   ```
2. Avec :
   ```
   ldapwhoami -x -ZZ -D uid=awa,ou=personnes,dc=atelier,dc=example -w awa-labo
   ```

**Tu dois obtenir :** La première est refusée : « Confidentiality required ». La seconde marche.

<details><summary>Bon à savoir, ou si ça bloque</summary>

`-ZZ` exige le chiffrement. À partir d’ici, ajoute `-ZZ` à toutes tes commandes.

</details>

## Vérifie ton travail

```bash
./labo ldap 4
```

## Explique-le avec tes mots

<details><summary>La première commande a été refusée. Le mot de passe est-il resté secret ?</summary>

Non. Il a déjà voyagé en clair avant le refus. Le réglage protège l’avenir, mais il faut aussi corriger les applis, puis changer les mots de passe qui sont passés en clair.

</details>

<details><summary>Une appli affiche « certificate verify failed ». Quel est le bon réflexe ?</summary>

Lui donner le certificat de l’autorité et vérifier le nom utilisé. Désactiver la vérification fait disparaître l’erreur et la protection avec.

</details>

[Tous les labs](README.md) · [Lab suivant](05-bloquer-les-essais-de-mots-de-passe.md)
