#!/bin/sh
# Annuaire de l'atelier. Les fichiers de travail sont dans ldap/travail.
set -e
umask 022
D=${DONNEES:-/var/lib/atelier}; mkdir -p "$D"
[ -f /ldap/travail/.neuf ] && rm -rf "$D"/* /ldap/travail/.neuf
[ -f "$D/data.mdb" ] || slapadd -f /ldap/travail/slapd.conf -l /ldap/modele/depart.ldif
exec slapd -d 0 -f /ldap/travail/slapd.conf -h "ldap://0.0.0.0:389"
