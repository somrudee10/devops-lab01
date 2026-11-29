#!/bin/bash

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
    echo "ไม่พบไฟล์ $LOG_FILE"
    exit 2
fi

COUNT=$(grep -c ERROR "$LOG_FILE")
STATUS=$?

if [ "$STATUS" -gt 1 ]; then
    echo "ไม่สามารถตรวจสอบไฟล์ได้"
    exit 2
fi

echo "พบ ERROR $COUNT บรรทัดใน $LOG_FILE"

if [ "$COUNT" -gt 0 ]; then
    exit 1
fi

exit 0
