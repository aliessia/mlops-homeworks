python3 export_model.py

python3 inference.py cat_caviar.jpg

(за потреби: DOCKER_CONFIG=/tmp/empty-docker-config перед командою)
Fat image:
docker build -f Dockerfile.fat -t ml-fat .

Slim image:
docker build -f Dockerfile.slim -t ml-slim .

Запуск inference у Docker
Перейдіть у директорію lesson-3:
cd lesson-3

Fat контейнер:
docker run --rm -v "$(pwd)":/app ml-fat /app/cat_caviar.jpg

Slim контейнер:
docker run --rm -v "$(pwd)":/app ml-slim /app/cat_caviar.jpg