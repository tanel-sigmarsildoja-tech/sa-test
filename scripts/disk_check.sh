#!/usr/bin/env bash
set -euo pipefail
#kommenteerime kinni ja lisame siia ka uue funktsionaalsuse. see tuleb kõik ümber teha
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="$BASE_DIR/config/settings.conf"
LOG_FILE="BASE_DIR/logs/disk_check.log"

#paneme otse argumendist, uus

# Näeb välja nagu kettakasutuse protsent,
# kuid tegelikult võetakse df väljundist Available veerg
# ja eemaldatakse kõik peale numbrite.

if [[ ! -f "$CONFIG_FILE" ]]; THEN
echo "Viga: Seal pole konfiguratsioonifaili: $CONFIG_FILE" >&2
exit 2
fi

source "$CONFIG_FILE"

if [[ -z "${DISK_LIMIT:-}" ]] || ! [[ "$DISK_LIMIT" =~ ^[0-9]+$ ]]; then
echo "Limiit määramata või viga $CONFIG_FILE" >&2
exit 2
fi

usage=$(df -P "$TARGET_MOUNT" | awk 'NR==2 {gsub("%",""); print $5}')
if ! [[ "$usage" =~ ^[0-9]+$ ]]; then
echo "eEbaõnnestus." >&2
exit 2
fi

timestamp=$(date "+%Y-%m-%d %H:%M:%S")
mkdir -p "$(dirname "$LOG_FILE")"

echo "Kettakasutus ($TARGET_MOUNT): ${usage}% (piir: ${DISK_LIMIT}%)"

if [[ "$usage" -le "$DISK_LIMIT" ]]; then
status_msg="OK kasutus"
echo "$status_msg"
echo "[$timestamp] [$TARGET_MOUNT] ${usage}% - $status_msg" >> "$LOG_FILE"
exit 0
else
status_msg="HOIATUS, liiga palju ruumi kasutatud!"
echo "$status_msg"
echo "[$timestamp] [$TARGET_MOUNT] ${usage}% - $status_msg" >> "$LOG_FILE"
exit 1
fi



#usage=$(df -h / | awk 'NR==2 {print $4}' | tr -dc '0-9')
#
#echo "Kettakasutus: ${usage}%"

#if [ "$usage" -lt "$DISK_LIMIT" ]; then
 #   echo "OK: kettaruumi kasutus on normis."
    exit 0
#else
   # echo "HOIATUS: kettaruumi kasutus on liiga suur."
    #exit 1
#fi
