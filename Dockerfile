# syntax=docker/dockerfile:1
# Сайт уже собран (index.html, assets и медиа лежат в корне репозитория),
# поэтому образу нужен только веб-сервер.
FROM nginx:1.30-alpine-slim

COPY <<'EOF' /etc/nginx/conf.d/default.conf
server {
    listen 80;
    server_name _;
    server_tokens off;
    root /usr/share/nginx/html;

    gzip on;
    gzip_vary on;
    gzip_proxied any;
    gzip_types text/css application/javascript;

    # index.html проверяется при каждом заходе, чтобы новая версия была видна сразу
    location / {
        add_header Cache-Control "no-cache";
    }

    # в именах этих файлов есть хеш содержимого, поэтому их можно хранить долго
    location /assets/ {
        add_header Cache-Control "public, max-age=31536000, immutable";
    }

    # картинки и видео: имена без хеша, поэтому храним сутки
    location ~* \.(?:png|jpe?g|webp|mp4)$ {
        add_header Cache-Control "public, max-age=86400";
    }
}
EOF

# что не попадает в образ, перечислено в .dockerignore
COPY . /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
