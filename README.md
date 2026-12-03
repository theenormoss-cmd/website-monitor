# Website Availability Monitor

A lightweight Bash monitoring tool that checks website HTTP statuses and triggers real-time webhook alerts during outages.

## Usage
1. Make the script executable:
   ```bash
   chmod +x monitor.sh
```
2. (Optional) Set your webhook URL environment variable:
   ```bash
   export WEBHOOK_URL="YOUR_WEBHOOK_URL"
  ```
3. Run the monitor:
   ```bash
   ./monitor.sh
  ```
