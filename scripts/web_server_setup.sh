#!/bin/bash

sudo apt update -y
sudo apt install nginx -y

sudo systemctl start nginx
sudo systemctl enable nginx

echo "<h1>Private Web Server</h1>" | sudo tee /var/www/html/index.html
echo "Hostname: $(hostname)" | sudo tee -a /var/www/html/index.html
echo "Time: $(date)" | sudo tee -a /var/www/html/index.html

