#!/usr/bin/env bash
# Promote the image tag running in staging to prod, as a commit. Push it to deploy.
set -euo pipefail
cd "$(dirname "$0")"
tag=$(awk '/newTag:/{gsub(/"/,"",$2); print $2; exit}' overlays/staging/kustomization.yaml)
sed -i -E "s/(newTag: )\"[^\"]*\"/\1\"$tag\"/" overlays/prod/kustomization.yaml
git add overlays/prod/kustomization.yaml
git commit -m "deploy(prod): promote $tag from staging"
echo "committed prod -> $tag; push to deploy"
