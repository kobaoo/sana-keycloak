FROM quay.io/keycloak/keycloak:26.6.0 AS builder

ENV KC_HEALTH_ENABLED=true
ENV KC_METRICS_ENABLED=true
ENV KC_DB=postgres

WORKDIR /opt/keycloak
RUN /opt/keycloak/bin/kc.sh build

FROM quay.io/keycloak/keycloak:26.6.0
COPY --from=builder /opt/keycloak/ /opt/keycloak/

COPY ./theme /opt/keycloak/themes

ENTRYPOINT [ "/opt/keycloak/bin/kc.sh" ]