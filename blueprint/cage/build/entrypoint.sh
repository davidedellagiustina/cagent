#!/usr/bin/env sh
set -e

# Install sidecar CA certificate
CA_URL="http://sidecar:8080/ca.crt"
CA_DST="/usr/local/share/ca-certificates/sidecar.crt"
echo "Installing sidecar CA certificate..."
if curl -fsSL --connect-timeout 1 --max-time 3 "$CA_URL" -o "$CA_DST" 2>/dev/null; then
	update-ca-certificates --fresh
else
    echo "Download failed"
	rm -f "$CA_DST"
fi
echo

# Run additional executables
if [ -d /entrypoint ]; then
	for f in /entrypoint/*; do
		[ -f "$f" ] || continue
		chmod +x "$f" 2>/dev/null || true
		"$f"
		echo
	done
fi

exec "$@"
