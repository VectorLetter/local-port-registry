#!/usr/bin/env sh
set -eu

REGISTRY_HOME="${PORT_REGISTRY_HOME:-$HOME/.port-registry}"

mkdir -p "$REGISTRY_HOME"
cp "$(dirname "$0")/portreg.py" "$REGISTRY_HOME/portreg.py"
chmod +x "$REGISTRY_HOME/portreg.py"

if [ ! -f "$REGISTRY_HOME/claims.json" ]; then
  cat > "$REGISTRY_HOME/claims.json" <<'JSON'
{
  "version": 1,
  "updated_at": null,
  "claims": []
}
JSON
fi

python3 "$REGISTRY_HOME/portreg.py" gc >/dev/null

echo "Installed local-port-registry to $REGISTRY_HOME"
echo "Try: python3 $REGISTRY_HOME/portreg.py list"

