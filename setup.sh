#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "Node.js and npm are required. Install Node.js 18 or newer, then rerun ./setup.sh." >&2
  exit 1
fi

if ! command -v java >/dev/null 2>&1; then
  echo "A Java runtime is required to compile programs. Install Java 11 or newer, then rerun ./setup.sh." >&2
  exit 1
fi

npm install
echo "Dependencies are installed. Start the app with ./run.sh."
