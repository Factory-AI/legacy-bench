#!/usr/bin/env bash
set -euo pipefail
repo_url=https://github.com/Factory-AI/factory-mono.git
base_sha=6cdcf4ff45ee8a709e756699cce2142c2aa97c24
workdir=/workspace/factory-mono
mkdir -p /workspace
if [ ! -d "$workdir/.git" ]; then
  rm -rf "$workdir"
  clone_url="$repo_url"
  if [ -n "${GH_TOKEN:-}" ] && [[ "$repo_url" == https://github.com/* ]]; then
    clone_url="https://x-access-token:${GH_TOKEN}@github.com/${repo_url#https://github.com/}"
  fi
  git clone --no-tags --filter=blob:none "$clone_url" "$workdir"
fi
cd "$workdir"
git remote set-url origin "$repo_url" >/dev/null 2>&1 || true
git fetch --no-tags --depth=1 origin "$base_sha" || git fetch --no-tags origin "$base_sha"
git checkout --force "$base_sha"
git clean -fdx
echo "+ npm install"
npm install
echo "+ test ! -d packages/eslint-config || npm run setup --workspace=@factory/eslint-config"
test ! -d packages/eslint-config || npm run setup --workspace=@factory/eslint-config
echo "AutoEval repo ready at $(pwd) on $(git rev-parse HEAD)"
