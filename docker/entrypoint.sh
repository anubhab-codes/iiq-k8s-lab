#!/usr/bin/env bash
set -euo pipefail

TOMCAT_WEBAPPS="/usr/local/tomcat/webapps"
APP_NAME="identityiq"
APP_DIR="${TOMCAT_WEBAPPS}/${APP_NAME}"
CFG_SRC="/opt/iiq-config/iiq.properties"
CFG_DST="${APP_DIR}/WEB-INF/classes/iiq.properties"

echo "==> Starting IIQ container (role: ${IIQ_ROLE:-ui})"

# Wait for WAR explosion (Tomcat explodes WAR at startup, but we need to ensure folder exists)
# We'll create the folder if needed; Tomcat will still explode the WAR on start.
mkdir -p "${APP_DIR}/WEB-INF/classes"

# Copy iiq.properties if provided via ConfigMap mount
if [[ -f "${CFG_SRC}" ]]; then
  echo "==> Copying iiq.properties into webapp: ${CFG_DST}"
  cp -f "${CFG_SRC}" "${CFG_DST}"
else
  echo "==> WARNING: ${CFG_SRC} not found. Using image/default iiq.properties if present."
fi

# Optional: print DB URL line for sanity (won't print password)
if [[ -f "${CFG_DST}" ]]; then
  echo "==> iiq.properties (jdbc.url):"
  grep -E '^jdbc\.url=' "${CFG_DST}" || true
fi

echo "==> Launching Tomcat"
exec catalina.sh run