# ❇️ GLPI com Docker e Vagrant

Este repositório contém a configuração completa para criar um ambiente de desenvolvimento **GLPI** de forma automatizada, utilizando **Vagrant** e **Docker**.

Com apenas um comando, você pode subir uma máquina virtual que instala o Docker e o Docker Compose, e em seguida, orquestra os containers do GLPI e do MariaDB. Isso garante um ambiente de desenvolvimento consistente e replicável para todos.

---

## 🚀 Tecnologias Utilizadas

* **Vagrant:** Para provisionar e gerenciar a máquina virtual.
* **Docker:** Para isolar e empacotar o GLPI e o banco de dados em containers.
* **Docker Compose:** Para orquestrar a execução de múltiplos containers (GLPI + MariaDB).
* **Ubuntu 22.04 LTS:** O sistema operacional da nossa máquina virtual.

---

## 📋 Pré-requisitos

Certifique-se de que você tem os seguintes softwares instalados em seu computador:

* [**Vagrant**](https://www.vagrantup.com/downloads)
* [**VirtualBox**](https://www.virtualbox.org/wiki/Downloads)

---

## ⚙️ Como Usar

Siga estes passos simples para ter o ambiente GLPI rodando em sua máquina:

1.  **Clone o Repositório:**
    ```bash
    git clone https://github.com/WellingtonSilva12/glpi-docker.git
    cd glpi-docker
    ```

2.  **Inicie a Máquina Virtual:**
    O Vagrant fará o download da box do Ubuntu, instalará o Docker e, em seguida, iniciará os containers do GLPI e MariaDB. Este processo pode levar alguns minutos.
    ```bash
    vagrant up
    ```

3.  **Acesse o GLPI:**
    Após a conclusão do processo, o GLPI estará disponível no seu navegador.
    * Acesse: **http://localhost:8080**

4.  **Credenciais de Acesso (Iniciais):**
    * **Usuário:** `glpi`
    * **Senha:** `glpi`

---

## 🛠️ Detalhes da Configuração

### Vagrantfile
-   **Sistema Operacional:** `ubuntu/jammy64` (Ubuntu 22.04 LTS).
-   **Recursos:** 2 CPUs e 4GB de RAM (configurável no provedor `virtualbox`).
-   **Rede:** O tráfego da porta 80 do container é redirecionado para a porta **8080** do seu host.
-   **Provisionamento:** O script `provision.sh` é executado automaticamente.

### 📜 provision.sh
Este script shell é responsável por:
1.  Atualizar o sistema operacional.
2.  Instalar o Docker e o Docker Compose.
3.  Configurar o usuário `vagrant` para usar o Docker sem `sudo`.
4.  Copiar os arquivos de configuração do Docker Compose e iniciar os containers.

### 🐋 docker-compose.yml
Define os dois serviços necessários para o GLPI:
-   **`glpi`**: Container com a aplicação web, usando a imagem `diouxx/glpi`.
-   **`mariadb`**: Container com o banco de dados MariaDB, usando a imagem `mariadb:10.6`.
-   **Persistência de Dados**: Os volumes `glpi_data`, `glpi_plugins` e `mariadb_data` garantem que seus dados e configurações não sejam perdidos ao recriar os containers.

---

## 💠 Comandos Úteis

* **Acessar a VM:**
    ```bash
    vagrant ssh
    ```
* **Destruir a VM e todos os recursos:**
    ```bash
    vagrant destroy -f
    ```
* **Ver os containers em execução dentro da VM:**
    ```bash
    # Primeiro acesse a VM com 'vagrant ssh'
    docker ps
    ```
* **Ver os logs dos serviços Docker:**
    ```bash
    # Primeiro acesse a VM com 'vagrant ssh'
    docker compose logs
    ```