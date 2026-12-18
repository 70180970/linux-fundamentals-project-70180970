#!/bin/bash
# Checks /health.txt on localhost and logs the result

LOG_FILE="$HOME/healthcheck.log"
URL="http://localhost/health.txt"
DATE_NOW=$(date "+%Y-%m-%d %H:%M:%S")

STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$STATUS_CODE" -eq 200 ]; then
  echo "$DATE_NOW - OK (HTTP $STATUS_CODE)" >> "$LOG_FILE"
  exit 0
else
  echo "$DATE_NOW - FAIL (HTTP $STATUS_CODE)" >> "$LOG_FILE"
  echo "Health check failed with HTTP status $STATUS_CODE" >&2
  exit 1
fi
