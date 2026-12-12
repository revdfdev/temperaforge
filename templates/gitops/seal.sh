#!/usr/bin/env bash
# Encrypt overlays/<env>/secret.env into overlays/<env>/sealed-secret.yaml.
# secret.env is gitignored; only the sealed file is committed. Needs kubeseal and cluster access.
set -euo pipefail
env="${1:?usage: ./seal.sh <staging|prod>}"
dir="$(cd "$(dirname "$0")" && pwd)/overlays/$env"
ns=$(awk '/^namespace:/{print $2}' "$dir/kustomization.yaml")
name=$(awk '/^  name:/{print $2; exit}' "$dir/sealed-secret.yaml")
kubectl create secret generic "$name" -n "$ns" --from-env-file="$dir/secret.env" --dry-run=client -o yaml \
  | kubeseal --format yaml > "$dir/sealed-secret.yaml"
echo "sealed: $dir/sealed-secret.yaml"
