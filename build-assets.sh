#!/bin/sh
# Baut die Frontend-Assets (Vite) nach src/public/build in einem Wegwerf-Container.
# Auf dem NAS und im PHP-Image gibt es kein Node; Vite 7 braucht Node >= 20.
# Nach jeder Änderung an src/resources/css oder src/resources/js ausführen.
# Aufruf: ./build-assets.sh

# Container Station setzt HOME auf ein nicht beschreibbares Verzeichnis (siehe README.md).
export DOCKER_CONFIG="${DOCKER_CONFIG:-/share/homes/$(id -un)/.docker}"

cd "$(dirname "$0")" || exit 1

docker run --rm -u "$(id -u):$(id -g)" -v "$PWD/src:/app" -w /app \
    -e HOME=/tmp node:22-alpine sh -c 'npm install && npm run build'
