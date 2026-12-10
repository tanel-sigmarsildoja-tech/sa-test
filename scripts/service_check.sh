#!/usr/bin/env bash
set -euo pipefail
service="{$1:-}"

# Kontrollib ainult, kas sellise nimega unit-file on süsteemis olemas.
# See ei tõenda, et teenus hetkel töötab.
# Teeme palju lihtsamalt
if [[ -z "$service" ]]; then
    echo "Teenuse nimi märkimata, kasutus $0" >&2
    exit 2
fi


if systemctl is-active --quiet "${service}.service"; then
echo "Teenus $service töötab"
exit 0
else
echo "Teenus $service ei tööta"
exit 1
fi
