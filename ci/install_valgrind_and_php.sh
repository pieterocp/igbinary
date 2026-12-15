#!/bin/sh
# Installs valgrind and a custom php build inside an image based on the php docker image.
# Run from /code with ci/ available. Required env: PHP_CONFIGURE_ARGS, PHP_CUSTOM_VERSION, CFLAGS (optional)
set -eux
. /etc/os-release
ALLOW_UNAUTH=""
if [ "x${ID:-linux}" = "xdebian" ] && [ "x${VERSION_ID:-0}" = "x9" ]; then
    ALLOW_UNAUTH="--allow-unauthenticated"
fi
ci/adjust-debian-apt-sources.sh
apt-get update && apt-get install -y $ALLOW_UNAUTH valgrind && apt-get clean
apt-get install -y $ALLOW_UNAUTH libcurl4-openssl-dev
export CFLAGS
ci/install_php_custom.sh
ln -nsf "$(ci/generate_php_install_dir.sh)" /php-valgrind-install
