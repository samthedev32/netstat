#!/bin/bash

echo "Pulling docker-compose.yml"
wget -nc https://github.com/samthedev32/netstat/releases/latest/download/docker-compose.yml

echo "Pulling latest release"
wget -nc https://github.com/samthedev32/netstat/releases/latest/download/netstat.jar

echo "You might be prompted for a sudo password for starting docker"
sudo docker compose pull
sudo docker compose up -d
