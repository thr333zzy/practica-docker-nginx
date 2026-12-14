FROM nginx:alpine

COPY src/ /usr/share/nginx/html/
COPY docker/99-listen-port.sh /docker-entrypoint.d/99-listen-port.sh
RUN chmod +x /docker-entrypoint.d/99-listen-port.sh

EXPOSE 80
