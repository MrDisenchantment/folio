# folio

Готовая сборка сайта-портфолио. Запуск в Docker:

```
docker build -t folio .
docker run --rm -p 8080:80 folio
```

Сайт откроется на http://localhost:8080. Пуш в `main` вызывает service-puller, и сайт пересобирается на сервере (`.github/workflows/deploy.yml`).

## Запуск на сервере

`docker-compose.yml` собирает сайт из ветки `main` на GitHub и поднимает его, туннель Cloudflare и service-puller:

```
cp .env-example .env   # заполнить значения
docker compose up -d
```

Обновить только сайт вручную: `docker compose up -d folio`.

Адреса для Public Hostname в туннеле: сайт `http://folio:80`, service-puller `http://service-puller:8080`.
