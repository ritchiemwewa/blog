#!/bin/bash
set -euo pipefail
# GitHub redirects /releases/latest to /releases/tag/vX.Y.Z
VERSION=$(curl -fsSLI -o /dev/null -w '%{url_effective}' https://github.com/gohugoio/hugo/releases/latest)
VERSION="${VERSION##*/v}"
echo "Installing Hugo ${VERSION}"
curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${VERSION}/hugo_extended_${VERSION}_linux-amd64.tar.gz" | tar xz
./hugo --gc --minify
