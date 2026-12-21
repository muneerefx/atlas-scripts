#!/usr/bin/env bash
# Checks the download of server's "sdk" category (variable: external_artifact)
echo "external_artifact     = ${external_artifact:-<not set>}"
echo "EXTERNAL_ARTIFACTS_DIR = ${EXTERNAL_ARTIFACTS_DIR:-<not set>}"

for d in "${external_artifact:-}" \
         "${EXTERNAL_ARTIFACTS_DIR:-/nonexistent}/server_7e2s/sdk" \
         "$PWD/artifacts/sdk"; do
  [ -n "$d" ] && [ -d "$d" ] || continue
  echo "--- found folder: $d"
  ls -lR "$d"
  info=$(find "$d" -name build-info.txt | head -1)
  if [ -n "$info" ]; then
    echo "--- build-info.txt from the server:"
    cat "$info"
    echo "OK: got the server's sdk files"
    exit 0
  fi
done
echo "FAILED: no server sdk files found"
exit 1
