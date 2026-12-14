# practica-docker-nginx

Servidor web Nginx local con Docker Compose. El directorio `src` se monta en `/usr/share/nginx/html`, así que Nginx sirve `src/index.html` sin reconstruir la imagen.

## Qué hay en el repo

- `src/index.html` — página con el texto **Hola mundo**
- `docker-compose.yml` — servicio `web` con la imagen `nginx:alpine`, el puerto del host `8091` hacia el `80` del contenedor, y el volumen `./src:/usr/share/nginx/html`

## Cómo levantarlo

Hace falta Docker Engine y el plugin Compose.

```bash
docker compose up -d
```

Abre [http://localhost:8091](http://localhost:8091). Debes ver **Hola mundo**.

Para comprobarlo desde la terminal:

```bash
docker compose ps
curl -s http://127.0.0.1:8091
```

Para pararlo:

```bash
docker compose down
```

Si cambias `src/index.html`, recarga el navegador. El volumen ya apunta a ese directorio, no hace falta reconstruir el contenedor.

## Imagen y produccion

Al hacer push a `main`, GitHub Actions construye esta imagen, la publica en Docker Hub y despliega esa imagen en Render. Tambien publica `src/` en surge.sh.

- Imagen: https://hub.docker.com/r/wensindev/practica-docker-nginx
- Produccion: https://practica-docker-nginx.onrender.com
- Copia estatica: https://thr333zzy-docker-nginx.surge.sh

```bash
docker build -t practica-docker-nginx .
docker run --rm -p 8091:80 practica-docker-nginx
```

Secretos del repositorio, en Settings, Secrets and variables, Actions:

| Secreto | Uso |
| --- | --- |
| `DOCKERHUB_USERNAME` | Usuario de Docker Hub |
| `DOCKERHUB_TOKEN` | Access token de Docker Hub |
| `SURGE_TOKEN` | Token para publicar en surge.sh |
| `RENDER_API_KEY` | API key de Render |
| `RENDER_SERVICE_ID` | Id del servicio web en Render |
