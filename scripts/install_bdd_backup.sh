#!/bin/bash

## install server postgres

IP=$(hostname -I | awk '{print $2}')
APT_OPT="-o Dpkg::Progress-Fancy="0" -q -y"
LOG_FILE="/vagrant/logs/install_bdd_backup.log"
DEBIAN_FRONTEND="noninteractive"

#Utilisateur a créer (si un vide alors pas de création)
DBNAME="dvwa"
DBUSER="dvwa_user"
DBPASSWD="dvwa_password"
#Fichier sql à injecter (présent dans un sous répertoire)
DBFILE="files/creation_bdd.sql"

echo "START - install MariaDB - "$IP

echo "=> [1]: Install required packages ..."
DEBIAN_FRONTEND=noninteractive
apt-get install -o Dpkg::Progress-Fancy="0" -q -y \
	mariadb-server \
	mariadb-client \
   >> $LOG_FILE 2>&1

echo "=> [2]: Configuration du service"

echo "=> [2.1]: Configuration du service pour accepter les connexions distantes"
sed -i 's/^bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf
systemctl restart mariadb

echo "=> [2.2]: Création de l'utilisateur et de la base de données"

mysql -e "CREATE DATABASE $DBNAME" \
>> $LOG_FILE 2>&1
mysql -e "grant all privileges on $DBNAME.* to '$DBUSER'@'%' identified by '$DBPASSWD'" \
>> $LOG_FILE 2>&1


echo "=> [3]: Configuration de BDD"
if [ -f "$DBFILE" ] ;then
  mysql < /vagrant/$DBFILE \
  >> $LOG_FILE 2>&1
fi

echo "END - install MariaDB"

