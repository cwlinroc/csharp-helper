#!/usr/bin/env bash

set -e

CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

echo "Installing packages..."
pnpm install --frozen-lockfile

echo "Building extension..."
pnpm run compile

mkdir -p release
package_dir=$(mktemp -d release/.package.XXXXXX)
trap 'rm -rf -- "$package_dir"' EXIT

echo "Packaging extension..."
pnpm exec vsce package --no-dependencies --out "$package_dir/csharp-helper.vsix"
mv -f -- "$package_dir/csharp-helper.vsix" release/csharp-helper.vsix
echo "Release ready: release/csharp-helper.vsix"
