#!/bin/bash

echo "Pulling docker-compose.yml"
wget -nc https://github.com/samthedev32/netstat/releases/latest/download/docker-compose.yml

echo "Pulling latest release"
wget -nc https://github.com/samthedev32/netstat/releases/latest/download/netstat.jar

echo "Starting docker..."
docker compose pull
docker compose up -d
