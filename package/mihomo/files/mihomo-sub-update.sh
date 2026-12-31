#!/bin/sh
# Refresh /etc/mihomo/config.yaml from the URL in /etc/mihomo/subscription.url.
# Validates with `mihomo -t` before replacing; rolls back on failure.
# Ships with no URL: exits quietly when subscription.url is absent/empty.

URL_FILE=/etc/mihomo/subscription.url
CFG=/etc/mihomo/config.yaml
DIR=/etc/mihomo
TMP=/tmp/mihomo-sub.$$

[ -x /usr/bin/mihomo ] || { echo "mihomo binary missing"; exit 1; }

URL=""
[ -f "$URL_FILE" ] && URL=$(grep -v '^[[:space:]]*#' "$URL_FILE" | grep -v '^[[:space:]]*$' | head -n 1)
if [ -z "$URL" ]; then
	echo "no subscription url configured, skip"
	exit 0
fi

mkdir -p "$TMP"
if ! wget -q -O "$TMP/config.yaml" --timeout=60 "$URL"; then
	echo "download failed"
	rm -rf "$TMP"
	exit 1
fi
if [ ! -s "$TMP/config.yaml" ]; then
	echo "downloaded config is empty"
	rm -rf "$TMP"
	exit 1
fi
if ! /usr/bin/mihomo -t -d "$TMP" -f "$TMP/config.yaml" >/dev/null 2>&1; then
	echo "config validation failed, keep old config"
	rm -rf "$TMP"
	exit 1
fi
[ -f "$CFG" ] && cp -f "$CFG" "$CFG.bak"
mv -f "$TMP/config.yaml" "$CFG"
rm -rf "$TMP"
/etc/init.d/mihomo restart >/dev/null 2>&1
echo "subscription applied"
