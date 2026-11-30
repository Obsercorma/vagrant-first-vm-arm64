# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
# configures the configuration version (we support older styles for
# backwards compatibility). Please don't change it unless you know what
# you're doing.
Vagrant.configure("2") do |config|
  config.vm.define "vm-main" do |machine|
  
    config.vm.box = "bento/debian-12"
    config.vm.box_version = "202510.26.0"

    machine.vm.hostname = "vm-main"

    machine.vm.network :private_network, ip: "192.168.56.80"
    
    # shared folder configuration
    # machine.vm.synced_folder "./data", "/vagrant_data", SharedFoldersEnableSymlinksCreate: false

    machine.vm.provider :virtualbox do |v|
      v.customize ["modifyvm", :id, "--name", "vm-main"]
      v.customize ["modifyvm", :id, "--groups", "/S7-projet"]
      v.customize ["modifyvm", :id, "--cpus", "2"]
      v.customize ["modifyvm", :id, "--memory", 1024]
      # Disabled on macOS because it causes issues with DNS resolution in some cases
      # v.customize ["modifyvm", :id, "--natdnshostresolver1", "off"]
      # v.customize ["modifyvm", :id, "--natdnsproxy1", "off"]
    end

    config.vm.provision "shell", inline: <<-SHELL
      sed -i 's/ChallengeResponseAuthentication no/ChallengeResponseAuthentication yes/g' /etc/ssh/sshd_config    
      sleep 3
      service ssh restart
    SHELL

    machine.vm.provision "shell", path: "scripts/install_sys.sh"
    machine.vm.provision "shell", path: "scripts/install_bastion.sh"
    machine.vm.provision "shell", path: "scripts/install_web_proxy.sh"
  end

  config.vm.define "vm-backend" do |machine|
    
    config.vm.box = "bento/debian-12"
    config.vm.box_version = "202510.26.0"

    machine.vm.hostname = "vm-backend"
    

    machine.vm.network :private_network, ip: "192.168.56.82"
    
    # shared folder configuration
    # machine.vm.synced_folder "./data", "/vagrant_data", SharedFoldersEnableSymlinksCreate: false

    machine.vm.provider :virtualbox do |v|
      v.customize ["modifyvm", :id, "--name", "vm-backend"]
      v.customize ["modifyvm", :id, "--groups", "/S7-projet"]
      v.customize ["modifyvm", :id, "--cpus", "2"]
      v.customize ["modifyvm", :id, "--memory", 1024]
      # Disabled on macOS because it causes issues with DNS resolution in some cases
      # v.customize ["modifyvm", :id, "--natdnshostresolver1", "off"]
      # v.customize ["modifyvm", :id, "--natdnsproxy1", "off"]
    end
    config.vm.provision "shell", inline: <<-SHELL
      sed -i 's/ChallengeResponseAuthentication no/ChallengeResponseAuthentication yes/g' /etc/ssh/sshd_config    
      sleep 3
      service ssh restart
    SHELL

    machine.vm.provision "shell", path: "scripts/install_sys.sh"
    machine.vm.provision "shell", path: "scripts/ssh_vm_children.sh"
    machine.vm.provision "shell", path: "scripts/install_bdd_backup.sh"
  end

  config.vm.define "vm-frontend" do |machine|
    
    config.vm.box = "bento/debian-12"
    config.vm.box_version = "202510.26.0"

    machine.vm.hostname = "vm-frontend"
    

    machine.vm.network :private_network, ip: "192.168.56.81"
    
    # shared folder configuration
    # machine.vm.synced_folder "./data", "/vagrant_data", SharedFoldersEnableSymlinksCreate: false

    machine.vm.provider :virtualbox do |v|
      v.customize ["modifyvm", :id, "--name", "vm-frontend"]
      v.customize ["modifyvm", :id, "--groups", "/S7-projet"]
      v.customize ["modifyvm", :id, "--cpus", "2"]
      v.customize ["modifyvm", :id, "--memory", 1024]
      # Disabled on macOS because it causes issues with DNS resolution in some cases
      # v.customize ["modifyvm", :id, "--natdnshostresolver1", "off"]
      # v.customize ["modifyvm", :id, "--natdnsproxy1", "off"]
    end
    config.vm.provision "shell", inline: <<-SHELL
      sed -i 's/ChallengeResponseAuthentication no/ChallengeResponseAuthentication yes/g' /etc/ssh/sshd_config    
      sleep 3
      service ssh restart
    SHELL

    machine.vm.provision "shell", path: "scripts/install_sys.sh"
    machine.vm.provision "shell", path: "scripts/ssh_vm_children.sh"
    machine.vm.provision "shell", path: "scripts/install_bdd.sh"
    machine.vm.provision "shell", path: "scripts/install_web_dvwa.sh"
  end
end
