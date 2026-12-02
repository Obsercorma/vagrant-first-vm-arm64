#!/bin/bash

set -e

install -d -m 700 -o vagrant -g vagrant /home/vagrant/.ssh

touch /home/vagrant/.ssh/authorized_keys

cat /vagrant/.ssh/bastion_rsa.pub \
    >> /home/vagrant/.ssh/authorized_keys
cat /vagrant/.ssh/ext_key.pub \
    >> /home/vagrant/.ssh/authorized_keys

chown vagrant:vagrant /home/vagrant/.ssh/authorized_keys
chmod 600 /home/vagrant/.ssh/authorized_keys