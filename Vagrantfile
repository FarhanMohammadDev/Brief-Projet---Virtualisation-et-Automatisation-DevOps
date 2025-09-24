# Vagrantfile - Projet infra simple : web-server (Ubuntu) + db-server (CentOS 9)
Vagrant.configure("2") do |config|
  # --- Web server (Ubuntu 22.04)
  config.vm.define "web-server" do |web|
    web.vm.box = "ubuntu/jammy64"
    web.vm.hostname = "web-server"
    web.vm.network "private_network", ip: "192.168.56.10"
    web.vm.synced_folder "./website", "/var/www/html"
    web.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
    end
    web.vm.provision "shell", path: "scripts/provision-web-ubuntu.sh"
  end

  # --- DB server (CentOS 9 Stream)
  config.vm.define "db-server" do |db|
    db.vm.box = "generic/centos9s"
    db.vm.hostname = "db-server"
    db.vm.network "private_network", ip: "192.168.56.20"
    db.vm.network "forwarded_port", guest: 3306, host: 3307, host_ip: "127.0.0.1"
    db.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
    end
    db.vm.provision "shell", path: "scripts/provision-db-centos.sh"
  end
end
