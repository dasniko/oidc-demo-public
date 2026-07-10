# syntax=docker/dockerfile:1

FROM nginx:1.30.3-alpine

COPY docker/default.conf /etc/nginx/conf.d/default.conf
COPY src/ /usr/share/nginx/html/
COPY docker/render-env-config.sh /docker-entrypoint.d/render-env-config.sh
RUN chmod +x /docker-entrypoint.d/render-env-config.sh

EXPOSE 80
