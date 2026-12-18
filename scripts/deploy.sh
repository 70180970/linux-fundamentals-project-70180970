#!/bin/bash
# Builds the Docker image, replaces the old container, and runs healthcheck.sh

PROJECT_DIR="$HOME/linux-fundamentals-project-70180970"
IMAGE_NAME="portfolio:1.0"
CONTAINER_NAME="portfolio-app"

if [ ! -d "$PROJECT_DIR" ]; then
  echo "Error: Project directory $PROJECT_DIR not found." >&2
  exit 1
fi

cd "$PROJECT_DIR" || exit 1

docker build -t "$IMAGE_NAME" . || { echo "Error: Docker build failed." >&2; exit 1; }
docker stop "$CONTAINER_NAME" 2>/dev/null || true
docker rm "$CONTAINER_NAME" 2>/dev/null || true
docker run -d --name "$CONTAINER_NAME" --restart unless-stopped -p 80:80 "$IMAGE_NAME" || { echo "Error: Docker run failed." >&2; exit 1; }

sleep 2
"$PROJECT_DIR/scripts/healthcheck.sh"
exit $?
