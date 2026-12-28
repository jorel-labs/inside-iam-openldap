#!/bin/sh
# Annuaire LDAP du labo : données fictives, créées au premier démarrage, remises à neuf par ./labo zero.
set -e
cd "$(dirname "$0")"
[ -f /tmp/annuaire/data.mdb ] || { mkdir -p /tmp/annuaire; slapadd -f slapd.conf -l entreprise.ldif; }
exec slapd -d 0 -f slapd.conf -h "ldap://0.0.0.0:${PORT_LDAP:-389}"
