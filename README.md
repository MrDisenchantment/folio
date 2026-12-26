# folio

Готовая сборка сайта-портфолио. Запуск в Docker:

```
docker build -t folio .
docker run --rm -p 8080:80 folio
```

Сайт откроется на http://localhost:8080. Пуш в `main` публикует образ в Docker Hub (`.github/workflows/docker.yml`).

## Запуск на сервере

`docker-compose.yml` поднимает сайт, туннель Cloudflare и service-puller:

```
cp .env-example .env   # заполнить значения
docker compose up -d
```

Адреса для Public Hostname в туннеле: сайт `http://folio:80`, service-puller `http://service-puller:8080`.
