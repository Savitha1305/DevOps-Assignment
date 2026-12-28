#!/bin/bash

URL="http://localhost"

echo "================================"
echo "     APPLICATION HEALTH CHECK"
echo "================================"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

echo "Application URL: $URL"

if [[ "$STATUS" =~ ^[23][0-9][0-9]$ ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $STATUS"
fi

echo "================================"