FROM debian:12-slim
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends slapd ldap-utils openssl && rm -rf /var/lib/apt/lists/*
COPY slapd.conf entreprise.ldif demarrer.sh /annuaire/
CMD ["sh", "/annuaire/demarrer.sh"]
