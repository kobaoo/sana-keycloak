FROM quay.io/keycloak/keycloak:26.6.0

COPY ./theme /opt/keycloak/themes:ro
COPY ./realm-config /opt/keycloak/data/import

ENTRYPOINT [ "/opt/keycloak/bin/kc.sh" ]