# Problem Statement 2 – DevOps Automation Scripts

## Overview

This project implements two DevOps automation tasks using Bash scripting.

## Objective 1: System Health Monitoring Script

**File:** `system_health.sh`

This script monitors Linux system health by checking:

- CPU usage
- Memory usage
- Disk usage
- Top running processes

It uses predefined thresholds of 80%. If CPU, memory, or disk usage exceeds the threshold, an alert is displayed and saved in a log file.

### Execute

```bash
chmod +x system_health.sh
bash system_health.sh
```

### Technologies
- Bash
- Linux commands
- Docker Ubuntu 24.04

## Objective 2: Application Health Checker

**File:** `app_health_check.sh`

This script checks application availability using HTTP response codes.

- HTTP 2xx and 3xx: Application UP
- Other HTTP responses or connection failures: Application DOWN
- Saves health-check results in `app_health.log`.

### Execute

```bash
chmod +x app_health_check.sh
./app_health_check.sh https://example.com
```

### Test Application Failure

```bash
./app_health_check.sh http://127.0.0.1:9999
```

## Project Structure

```text
problem-statement-2/
├── system_health.sh
├── app_health_check.sh
├── app_health.log
├── system_health.log
└── README.md
```

## Testing Results

| Test | Result |
|---|---|
| CPU monitoring | Successful |
| Memory monitoring | Successful |
| Disk monitoring | Successful |
| Process monitoring | Successful |
| Application HTTP 200 | UP |
| Application connection failure | DOWN |
| Log generation | Successful |

## Conclusion

Both automation scripts were implemented and tested successfully using Bash. These scripts demonstrate basic system monitoring and application availability checking for DevOps operations.