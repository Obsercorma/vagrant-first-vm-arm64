#!/bin/bash

## install web server with php

IP=$(hostname -I | awk '{print $2}')

APT_OPT="-o Dpkg::Progress-Fancy="0" -q -y"
LOG_FILE="/vagrant/logs/install_web.log"
DEBIAN_FRONTEND="noninteractive"

echo "START - install web Server - "$IP

echo "=> [1]: Installing required packages..."
apt-get install $APT_OPT \
  apache2 \
  php \
  libapache2-mod-php \
  php-mysql \
  php-intl \
  php-curl \
  php-xmlrpc \
  php-soap \
  php-gd \
  php-json \
  php-cli \
  php-pear \
  php-xsl \
  php-zip \
  php-mbstring \
  >> $LOG_FILE 2>&1


echo "=> [2]: Installing DVWA Application"

mkdir -p /var/www/html/dvwa
git clone https://github.com/digininja/DVWA.git /var/www/html/dvwa

echo "=> [4]: Configuration DVWA"
cp /var/www/html/dvwa/config/config.inc.php.dist /var/www/html/dvwa/config/config.inc.php
sed -i -f /dev/stdin /var/www/html/dvwa/config/config.inc.php <<'EOF'
s|^[[:space:]]*\$_DVWA.*'db_server'.*|$_DVWA[ 'db_server' ]   = getenv('DB_SERVER') ?: '192.168.56.82';|
s|^[[:space:]]*\$_DVWA.*'db_database'.*|$_DVWA[ 'db_database' ] = getenv('DB_DATABASE') ?: 'dvwa';|
s|^[[:space:]]*\$_DVWA.*'db_user'.*|$_DVWA[ 'db_user' ]     = getenv('DB_USER') ?: 'dvwa_user';|
s|^[[:space:]]*\$_DVWA.*'db_password'.*|$_DVWA[ 'db_password' ] = getenv('DB_PASSWORD') ?: 'dvwa_password';|
s|^[[:space:]]*\$_DVWA.*'db_port'.*|$_DVWA[ 'db_port']      = getenv('DB_PORT') ?: '3306';|
EOF

echo "=> [3]: Apache2 configuration"
echo "<VirtualHost *:8082>
    # ServerName www.example.com
    ServerAdmin webmaster@localhost
    DocumentRoot /var/www/html/dvwa

    ErrorLog \${APACHE_LOG_DIR}/error.log
    CustomLog \${APACHE_LOG_DIR}/access.log combined
</VirtualHost>" > /etc/apache2/sites-enabled/000-default.conf

echo "=> [4]: Finding and enabling the ports"
sed -i 's/^Listen 80/Listen 8082/' /etc/apache2/ports.conf

echo "=> [5]: Restarting Apache2 service"
systemctl restart apache2

echo "END - install Web DVWA"

