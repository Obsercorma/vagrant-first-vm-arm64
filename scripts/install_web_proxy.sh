#!/bin/bash

## install web server with php

IP=$(hostname -I | awk '{print $2}')

APT_OPT="-o Dpkg::Progress-Fancy="0" -q -y"
LOG_FILE="/vagrant/logs/install_web_proxy.log"
DEBIAN_FRONTEND="noninteractive"
WEBSERVER_HOST=192.168.56.81
WEBSERVER_PORT=8082

echo "START - install web Server - "$IP

echo "=> [1]: Installing required packages..."
apt-get install $APT_OPT \
  apache2 \
  >> $LOG_FILE 2>&1

echo "=> [2]: Installing the proxy module"
sudo a2enmod proxy
sudo a2enmod proxy_http
sudo a2enmod headers
sudo a2enmod rewrite
a2enmod proxy_wstunnel

echo "[=> [3]: Configuring the proxy"

echo "<VirtualHost *:80>

    ServerName app.example.com

    ProxyPreserveHost On

    ProxyPass / http://${WEBSERVER_HOST}:${WEBSERVER_PORT}/
    ProxyPassReverse / http://${WEBSERVER_HOST}:${WEBSERVER_PORT}/

    ErrorLog \${APACHE_LOG_DIR}/app-error.log
    CustomLog \${APACHE_LOG_DIR}/app-access.log combined

</VirtualHost>" > /etc/apache2/sites-enabled/000-default.conf

echo "=> [4]: Restarting Apache2"
systemctl restart apache2

echo "END - install Web Proxy Server"