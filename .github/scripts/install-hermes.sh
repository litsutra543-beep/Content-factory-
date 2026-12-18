#!/usr/bin/env bash
set -euo pipefail

curl -fsSL https://hermesagent.com/install.sh | bash -s -- \
  --non-interactive \
  --no-gateway-service

hermes_bin="$HOME/.local/bin/hermes"
if [[ ! -x "$hermes_bin" ]]; then
  echo "Hermes installer finished, but $hermes_bin was not created." >&2
  exit 1
fi

if [[ -n "${GITHUB_PATH:-}" ]]; then
  printf '%s\n' "$HOME/.local/bin" >> "$GITHUB_PATH"
fi

echo "Hermes Agent installed at $hermes_bin"
