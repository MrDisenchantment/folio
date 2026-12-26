# folio

Готовая сборка сайта-портфолио. Запуск в Docker:

```
docker build -t folio .
docker run --rm -p 8080:80 folio
```

Сайт откроется на http://localhost:8080. Пуш в `main` публикует образ в Docker Hub (`.github/workflows/docker.yml`).
