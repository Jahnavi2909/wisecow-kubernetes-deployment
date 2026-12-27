
#!/bin/bash

# Application Health Checker Script

APP_URL="${1:-https://example.com}"
LOG_FILE="app_health.log"

echo "=================================="
echo "     APPLICATION HEALTH CHECK"
echo "=================================="

echo "Checking application: $APP_URL"

# Check application HTTP response
HTTP_STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" \
    --connect-timeout 5 --max-time 10 "$APP_URL")

if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$ ]] || \
   [[ "$HTTP_STATUS" =~ ^3[0-9][0-9]$ ]]; then

    STATUS="UP"
    MESSAGE="Application is working correctly. HTTP Status: $HTTP_STATUS"

else

    STATUS="DOWN"
    MESSAGE="Application is unavailable or returned HTTP Status: ${HTTP_STATUS:-000}"

fi

echo "Application Status: $STATUS"
echo "$MESSAGE"

# Save result in log file
echo "$(date): $STATUS - $MESSAGE" >> "$LOG_FILE"

echo ""
echo "Health check completed."
echo "Report saved in $LOG_FILE"
