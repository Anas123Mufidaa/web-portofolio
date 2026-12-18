#!/bin/sh
set -eu

# Vercel's Other preset starts without a Dart SDK.
version=3.13.0
case "$(uname -s)-$(uname -m)" in
  Linux-x86_64) platform=linux-x64 ;;
  Linux-aarch64) platform=linux-arm64 ;;
  Darwin-arm64) platform=macos-arm64 ;;
  Darwin-x86_64) platform=macos-x64 ;;
  *) echo "Unsupported build platform" >&2; exit 1 ;;
esac

sdk_dir=$(mktemp -d)
archive="dartsdk-$platform-release.zip"
url="https://storage.googleapis.com/dart-archive/channels/stable/release/$version/sdk/$archive"
echo "Installing Dart $version for $platform"
(
  cd "$sdk_dir"
  curl -fsSL --retry 3 "$url" -o "$archive"
  curl -fsSL --retry 3 "$url.sha256sum" -o checksum
  if command -v sha256sum >/dev/null; then
    sha256sum -c checksum
  else
    shasum -a 256 -c checksum
  fi
  unzip -q "$archive"
  unlink "$archive"
)
export PATH="$sdk_dir/dart-sdk/bin:$PATH"
export PUB_CACHE="$sdk_dir/pub-cache"
export DART_SUPPRESS_ANALYTICS=true
if [ -z "${SITE_URL:-}" ]; then
  host=${VERCEL_PROJECT_PRODUCTION_URL:-${VERCEL_URL:-}}
  : "${host:?Configure SITE_URL or enable Vercel system environment variables}"
  export SITE_URL="https://$host"
fi

dart --version
dart pub get --enforce-lockfile
dart pub global activate jaspr_cli 0.23.5
npm run build
