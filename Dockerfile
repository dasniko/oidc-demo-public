# syntax=docker/dockerfile:1

FROM nginx:1.30.3-alpine

COPY docker/default.conf /etc/nginx/conf.d/default.conf
COPY docker/extra-locations/ /etc/nginx/extra-locations/
COPY src/ /usr/share/nginx/html/
COPY docker/render-env-config.sh /docker-entrypoint.d/render-env-config.sh
COPY docker/render-base-path.sh /docker-entrypoint.d/render-base-path.sh
RUN chmod +x /docker-entrypoint.d/render-env-config.sh /docker-entrypoint.d/render-base-path.sh

EXPOSE 8080
