    #!/bin/bash
    set -euo pipefail
    
    # Atualizar sistema
    echo "➜ Atualizando pacotes..."
    apt-get update -qq
    apt-get upgrade -y -qq
    
    # Instalar Docker
    echo "➜ Instalando Docker..."
    apt-get install -y -qq \
        ca-certificates \
        curl \
        gnupg \
        lsb-release
    
    mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
      $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
    
    apt-get update -qq
    apt-get install -y -qq \
        docker-ce \
        docker-ce-cli \
        containerd.io \
        docker-compose-plugin
    
    # Configurar usuário vagrant para usar Docker sem sudo
    usermod -aG docker vagrant
    
    # Criar diretório para o GLPI
    mkdir -p /opt/glpi
    cd /opt/glpi
    # Copiar docker-compose.yml para a VM
    echo "➜ Copiando arquivo docker-compose.yml..."
    cp /vagrant/docker-compose.yml ./
    

    # Iniciar os containers
    echo "➜ Iniciando GLPI com Docker Compose..."
    docker compose up -d
    
    # Aguardar inicialização
    echo "➜ Aguardando inicialização do GLPI..."
    sleep 15
    
    # Mensagem final
    echo -e "\n✅ GLPI instalado com sucesso!"
    echo -e "Acesse: \033[1;34mhttp://localhost:8080\033[0m"
    echo -e "Credenciais iniciais:"
    echo -e " - Usuário: \033[1;32mglpi\033[0m"
    echo -e " - Senha: \033[1;32mglpi\033[0m"
    echo -e "\nConfiguração do banco de dados:"
    echo -e " - Host: \033[1;36mmariadb\033[0m"
    echo -e " - Usuário: \033[1;36mglpiuser\033[0m"
    echo -e " - Senha: \033[1;36mglpipassword\033[0m"
    echo -e " - Banco: \033[1;36mglpidb\033[0m"