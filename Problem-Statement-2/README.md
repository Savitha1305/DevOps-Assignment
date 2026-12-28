# Linux System Monitoring and Application Health Checker

## Project Overview
This project implements two Linux automation scripts using Bash scripting on an AWS EC2 Ubuntu instance.

## Objectives Implemented

### 1. System Health Monitoring
The `system_health.sh` script monitors:
- CPU Usage
- Memory Usage
- Disk Space
- Running Processes

It displays alerts when resource usage exceeds predefined thresholds.

### 2. Application Health Checker
The `app_health.sh` script checks application availability using HTTP status codes.

- HTTP 2xx and 3xx: Application UP
- Other responses or connection failures: Application DOWN

## Technologies Used
- Linux Ubuntu
- Bash Scripting
- AWS EC2
- GitHub
- curl

## How to Execute

### System Health Monitoring
```bash
chmod +x system_health.sh
./system_health.sh
```

### Application Health Checker
```bash
chmod +x app_health.sh
./app_health.sh
```

## Sample Results

### System Health Monitoring
- CPU Usage: 9.1%
- Memory Usage: 37%
- Disk Usage: 33%
- Running Processes: 147
- Status: Normal

### Application Health Checker
- HTTP Status Code: 200
- Application Status: UP

## Conclusion
Successfully implemented two Linux automation scripts using Bash scripting to monitor system resources and check application availability on an AWS EC2 Ubuntu instance.
