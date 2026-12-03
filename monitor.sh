#!/usr/bin/env bash
# ==============================================================================
# Script Name: monitor.sh
# Description: Checks HTTP availability of multiple websites, logs results with
#              severity levels, and sends webhook alerts on failure.
# ==============================================================================

# 1. Strict Error Handling
set -euo pipefail

# 2. Configuration
WEBSITES=(
    "https://example.com"
    "https://google.com"
)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/uptime.log"
WEBHOOK_URL="${WEBHOOK_URL:-}" # Reads from environment variable if set

# 3. Logging Helper Function
log_message() {
    local LEVEL="$1"
    local MESSAGE="$2"
    local TIMESTAMP
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$TIMESTAMP] [$LEVEL] $MESSAGE" | tee -a "$LOG_FILE"
}

# 4. Pre-Flight Checks (Dependency & Directory Validation)
if ! command -v curl &> /dev/null; then
    echo "[ERROR] 'curl' is not installed. Please install it and try again." >&2
    exit 1
fi

mkdir -p "$LOG_DIR"

# 5. Main Monitoring Loop
for URL in "${WEBSITES[@]}"; do
    # Capture HTTP status code; fallback to '000' if curl encounters a network/DNS error
    STATUS_CODE=$(curl -s -L -o /dev/null -w "%{http_code}" --max-time 10 "$URL" || echo "000")

    if [ "$STATUS_CODE" -eq 200 ]; then
        log_message "INFO" "UP - $URL returned HTTP $STATUS_CODE"
    else
        log_message "ERROR" "DOWN - $URL failed with HTTP $STATUS_CODE"
        
        if [ -n "$WEBHOOK_URL" ]; then
            curl -s -f -H "Content-Type: application/json" \
                 -d "{\"content\": \"🚨 ALERT: $URL is DOWN (HTTP $STATUS_CODE)\"}" \
                 "$WEBHOOK_URL" > /dev/null || log_message "WARN" "Failed to send webhook alert."
        fi
    fi
done

