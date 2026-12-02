
#!/bin/bash

set -euo pipefail

IP=$(hostname -I | awk '{print $2}')
USER="vagrant"
SSH_DIR="/home/vagrant/.ssh"
KEY="$SSH_DIR/bastion_rsa"
LOG_FILE="/vagrant/logs/install_bastion.log"

echo "START - install Bastion - $IP"

echo "=> [1]: Preparing SSH directory"

install -d -m 700 -o "$USER" -g "$USER" "$SSH_DIR"

echo "=> [2]: Generating SSH key pair"

if [ ! -f "$KEY" ]; then
    sudo -u "$USER" ssh-keygen \
        -t rsa \
        -f "$KEY" \
        -N "" \
        -C "vm-main-bastion"
fi

echo "=> [3]: Defining SSH configuration"

cat > "$SSH_DIR/config" <<EOF
Host bdd
    HostName 192.168.56.81
    User vagrant
    IdentityFile $KEY
    IdentitiesOnly yes
    StrictHostKeyChecking accept-new

Host dvwa
    HostName 192.168.56.82
    User vagrant
    IdentityFile $KEY
    IdentitiesOnly yes
    StrictHostKeyChecking accept-new
EOF

chown -R "$USER:$USER" "$SSH_DIR"
chmod 700 "$SSH_DIR"
chmod 600 "$SSH_DIR/config"
chmod 600 "$KEY"

mkdir -p /vagrant/.ssh
mkdir -p /home/vagrant/.ssh
cp "$KEY.pub" /vagrant/.ssh/bastion_rsa.pub
cp "$KEY" /vagrant/.ssh/bastion_rsa
chmod 644 /vagrant/.ssh/bastion_rsa.pub
chmod 600 /vagrant/.ssh/bastion_rsa
cat /vagrant/.ssh/ext_key.pub >> /home/vagrant/.ssh/authorized_keys

echo "=> [4]: Testing SSH configuration"

sudo -u "$USER" ssh -G -F "$SSH_DIR/config" bdd \
    | grep -E 'hostname|user|identityfile'

echo "[SUCCESS] SSH configuration created!"

echo "END - install Bastion"
