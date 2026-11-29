#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# ==============================================================================
# Home Assistant Technitium DNS Server add-on
# Generates a fresh API token on every start. Technitium accepts it as a static
# session for the admin user; the start script uses it to apply the add-on
# options and nginx hands it to the web UI opened through ingress.
# ==============================================================================
set -e

mkdir -p /run/technitium
chmod 700 /run/technitium

token=$(head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')
(umask 077 && printf '%s' "${token}" > /run/technitium/api_token)
(umask 077 && printf 'map "" $technitium_token { default "%s"; }\n' "${token}" \
    > /run/technitium/nginx-token.conf)

# Token of earlier add-on versions, which was kept across restarts
rm -f /data/.addon_api_token
