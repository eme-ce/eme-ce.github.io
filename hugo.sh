#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

docker_up() {
  docker info >/dev/null 2>&1
}

ensure_orbstack() {
  docker_up && return 0
  open -ga OrbStack
  for _ in $(seq 1 60); do
    docker_up && return 0
    sleep 1
  done
  return 1
}

start() {
  ensure_orbstack
  docker compose up -d
}

stop() {
  docker_up && docker compose down || true
}

restart() {
  stop
  start
}

# "Mi Título Ñandú" -> "mi-titulo-nandu"
slugify() {
  printf '%s' "$*" \
    | sed -E 's/á|à|ä|â|Á|À|Ä|Â/a/g; s/é|è|ë|ê|É|È|Ë|Ê/e/g; s/í|ì|ï|î|Í|Ì|Ï|Î/i/g;
              s/ó|ò|ö|ô|Ó|Ò|Ö|Ô/o/g; s/ú|ù|ü|û|Ú|Ù|Ü|Û/u/g; s/ñ|Ñ/n/g; s/ç|Ç/c/g' \
    | LC_ALL=C tr '[:upper:]' '[:lower:]' \
    | LC_ALL=C sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g'
}

# Crea content/blog/<año>/YYYYMMDD-<titulo>.md (o carpeta, para bundle).
# tipos: post (default) | note (nota corta) | bundle (carpeta con imágenes/archivos)
new_post() {
  local title="${1:?uso: ./hugo.sh new <titulo> [post|note|bundle]}"
  local kind="${2:-post}"
  local slug
  slug="$(slugify "$title")"
  [[ -n "$slug" ]] || usage
  local name
  name="$(date +%Y%m%d)-${slug}"
  local dir="blog/$(date +%Y)"
  local args
  case "$kind" in
    post)   args=("$dir/${name}.md") ;;
    note)   args=(--kind note "$dir/${name}.md") ;;
    bundle) args=(--kind bundle "$dir/${name}") ;;
    *) usage ;;
  esac
  ensure_orbstack
  docker compose run --rm --no-deps --entrypoint hugo hugo new content "${args[@]}"
}

usage() {
  echo "uso: ./hugo.sh {start|stop|restart|clean|new <titulo> [post|note|bundle]}" >&2
  exit 1
}

clean() {
  docker_up && docker compose down -v --remove-orphans || true
  rm -rf "$ROOT_DIR/public" "$ROOT_DIR/resources" "$ROOT_DIR/.hugo_build.lock"
}

case "${1:-}" in
  start) start ;;
  stop) stop ;;
  restart) restart ;;
  clean) clean ;;
  new) shift; new_post "$@" ;;
  *) usage ;;
esac
