# Linux Fundamentals Project - 70180970

## Description
Personal portfolio website for Javeria Imran (BS Robotics and Artificial Intelligence, The University of Lahore), containerized with Docker (nginx:alpine), deployed on AWS EC2 (Ubuntu LTS), automated with Bash scripts and cron, and hardened using Linux security practices.

## Build and Run the Container
docker build -t portfolio:1.0 .
docker run -d --name portfolio-app --restart unless-stopped -p 80:80 portfolio:1.0

## Deploy on EC2
chmod 750 scripts/*.sh
./scripts/deploy.sh

## Hardening Measures Applied
1. System updates and unattended-upgrades enabled
2. SSH hardened (PermitRootLogin no, PasswordAuthentication no)
3. UFW firewall enabled (default deny incoming; allow SSH and HTTP port 80)
4. Only port 80 published via Docker; verified with ss -tulpn and docker ps
5. Unused services reviewed/disabled
6. Failed SSH login monitoring pipeline
7. Least privilege permissions (.pem 400, scripts 750, no secrets in repo/image)
8. Lynis security audit executed and suggestion applied
