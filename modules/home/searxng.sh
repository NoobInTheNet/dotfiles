# SPDX-License-Identifier: MPL-2.0
# shellcheck shell=bash
umask 077
state=$1
port=$2
server=$3

if [[ -L $state ]]; then
  echo "Refusing a linked search state directory." >&2
  exit 1
fi
mkdir -p "$state"
cd "$state" || exit 1
[[ -O . ]]
chmod 700 .

# Keep the secret out of the store, environment and process arguments.
settings=$(mktemp ./settings.XXXXXXXX)
trap 'rm -f -- "$settings"' EXIT
secret=$(openssl rand -hex 32)
cat >"$settings" <<EOF
use_default_settings: true
general:
  enable_metrics: false
search:
  formats: [html, json]
server:
  bind_address: "127.0.0.1"
  port: $port
  method: POST
  public_instance: false
  secret_key: "$secret"
EOF
mv -fT -- "$settings" settings.yml
exec env -i HOME="$HOME" PATH="$PATH" SEARXNG_SETTINGS_PATH="$PWD/settings.yml" \
  "$server" --listen="127.0.0.1:$port" searx.webapp:app
