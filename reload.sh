#!/bin/bash

# Step 1: Ask the user if they want to rebuild
echo "Do you want to build the containers? (y/N) [Auto-continue in 5 seconds]"

read -t 5 -n 1 -r user_input

if [[ $user_input =~ ^[Yy]$ ]]; then
    echo -e "\nBuilding and starting Docker containers..."
    docker compose down
    docker compose build --no-cache
else
    echo -e "\nProceeding without build..."
    docker compose down
    docker compose up -d
fi
    
# Step 2: Follow the logs for the 'backend' service
echo "Following logs for the 'backend' service..."
docker compose logs -f --timestamps backend web
