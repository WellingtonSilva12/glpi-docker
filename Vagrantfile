Vagrant.configure("2") do |config|
  # Configuração básica
  config.vm.box = "ubuntu/jammy64"  # Ubuntu 22.04 LTS
  config.vm.hostname = "glpi-server"
  
  # Configuração de recursos
  config.vm.provider "virtualbox" do |vb|
    vb.name = "glpi-docker"
    vb.memory = "4096"  # 4GB RAM recomendado para GLPI
    vb.cpus = 2
    vb.customize ["modifyvm", :id, "--ioapic", "on"]
  end
  
  # Configuração de rede
  config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1", auto_correct: true
  config.vm.network "forwarded_port", guest: 3306, host: 3307, auto_correct: true
  
  # Desativar atualizações automáticas do vbguest
  config.vbguest.auto_update = false
  
  # Provisionamento com Docker e GLPI
  config.vm.provision "shell", path: "provision.sh"
  
  # Mensagem pós-instalação
  config.vm.post_up_message = <<-MSG
  GLPI em Docker instalado com sucesso!

  Acesse a interface web em:
  http://localhost:8080

  Credenciais iniciais:
  - Usuário: glpi
  - Senha: glpi

  Comandos úteis:
  - vagrant ssh: Acessar a VM
  - docker ps: Ver containers em execução
  - docker compose logs: Ver logs dos serviços

  Os dados são persistidos em volumes Docker:
  - GLPI: /var/lib/docker/volumes/glpi_glpi_data
  - Plugins: /var/lib/docker/volumes/glpi_glpi_plugins
  - MariaDB: /var/lib/docker/volumes/glpi_mariadb_data
  MSG
end