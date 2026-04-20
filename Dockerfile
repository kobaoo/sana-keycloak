FROM quay.io/keycloak/keycloak:26.6.0

COPY ./theme /opt/keycloak/themes

ENTRYPOINT [ "/opt/keycloak/bin/kc.sh" ]