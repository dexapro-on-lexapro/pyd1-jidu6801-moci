#!/bin/bash
set -euo pipefail
files="$1"
packages="$2"
name=moci-0.2.0-r1.apk
curl --fail --silent --show-error --location --retry 3 --output "$packages/$name" \
    "https://github.com/HudsonGraeme/MoCI/releases/download/0.2.0/moci_0.2.0-r1_aarch64_cortex-a53.apk"
printf '%s  %s\n' 781ee4667a42787aed0ad67124637ac36309164d59614bd04e58d7e203a0a12c "$packages/$name" | sha256sum -c -
install -D -m 0644 "$(dirname "$0")/index.html" "$files/www/index.html"
install -D -m 0644 "$(dirname "$0")/LICENSE" "$files/usr/share/licenses/moci/LICENSE"
