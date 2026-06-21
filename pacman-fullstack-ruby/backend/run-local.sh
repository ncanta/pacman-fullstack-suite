#!/usr/bin/env sh
set -eu

cd "$(dirname "$0")"

if ! command -v bundle >/dev/null 2>&1; then
  echo "Bundler not found. Install with: gem install bundler"
  exit 1
fi

bundle install
mkdir -p data
PORT=${PORT:-8080} bundle exec rails server -b 0.0.0.0 -p "$PORT"
