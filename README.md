# Website Availability Monitor

A lightweight Bash monitoring tool that checks the HTTP status of multiple websites, records structured logs, and triggers real-time webhook alerts during outages.

## Features
- **Multi-Site Monitoring:** Checks a configurable array of URLs.
- **Structured Logging:** Outputs timestamped `INFO`, `WARN`, and `ERROR` logs.
- **Defensive Error Handling:** Validates dependencies (`curl`) and handles DNS/timeout failures gracefully.
- **Secure Alerting:** Supports Discord/Slack webhooks via environment variables.

## Usage
1. Make the script executable:
   ```bash
   chmod +x monitor.sh

