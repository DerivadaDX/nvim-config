#!/usr/bin/env bash

set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root_dir"

fail() {
  echo "$1" >&2
  exit 1
}

current_branch="$(git branch --show-current)"
if [[ "$current_branch" != "main" ]]; then
  fail "Este script debe ejecutarse desde la rama main"
fi

if ! git diff --quiet || ! git diff --cached --quiet; then
  fail "Hay cambios tracked sin commitear. Dejá el árbol limpio antes de hacer el release."
fi

git fetch --tags origin

head_tag="$(git tag --points-at HEAD --list 'v*' | head -n 1)"
if [[ -n "$head_tag" ]]; then
  fail "HEAD ya tiene el tag $head_tag"
fi

last_tag="$(git tag --list 'v*' --sort=-version:refname | head -n 1)"
if [[ -n "$last_tag" ]]; then
  commits_since_last_tag="$(git rev-list "${last_tag}..HEAD" --max-count=1)"
  if [[ -z "$commits_since_last_tag" ]]; then
    fail "No hay commits nuevos desde $last_tag"
  fi
fi

npm run version

if git diff --quiet -- package.json package-lock.json CHANGELOG.md; then
  fail "npm run version no produjo cambios de release"
fi

release_version="$(node -p "require('./package.json').version")"
release_tag="v${release_version}"

if git rev-parse --verify "refs/tags/${release_tag}" >/dev/null 2>&1; then
  fail "El tag ${release_tag} ya existe"
fi

git add package.json package-lock.json CHANGELOG.md
git commit -m "chore(release): ${release_tag}"
git tag "$release_tag"
git push origin main
git push origin "$release_tag"

echo "Release ${release_tag} publicado"
