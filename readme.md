# GLPI com Docker e Vagrant — ambiente de ITSM reproduzível

Ambiente completo de GLPI (gestão de chamados e ativos de TI) provisionado de forma automatizada: um comando sobe a máquina virtual, instala o Docker e orquestra GLPI + MariaDB com volumes persistentes.

## Por que este projeto

Trabalho com GLPI em produção — incluindo a migração da versão 9 para a 10 sem impacto operacional em ambiente com mais de 700 ativos. Este laboratório existe para testar configuração, plugin e atualização sem tocar no ambiente real, e para qualquer pessoa reproduzir o mesmo ambiente em minutos.

## Arquitetura

```mermaid
flowchart LR
    U[Usuário<br/>localhost:8080] --> VM[Vagrant<br/>Ubuntu 22.04<br/>2 CPU / 4 GB]
    VM --> G[Container GLPI<br/>diouxx/glpi :80]
    G --> M[(Container MariaDB 10.6<br/>volume persistente)]
    G --- V1[Volume glpi_data]
    G --- V2[Volume glpi_plugins]
```

## Stack

- **Vagrant + VirtualBox:** máquina virtual Ubuntu 22.04 LTS
- **Docker e Docker Compose:** GLPI e MariaDB containerizados
- **Shell Script:** provisionamento automático (`provision.sh`)
- **Volumes Docker:** dados, plugins e banco persistem entre recriações

## Como rodar

Pré-requisitos: Vagrant e VirtualBox.

```bash
git clone https://github.com/francisco-wellington/glpi-docker.git
cd glpi-docker
vagrant up
```

Acesse http://localhost:8080 — usuário inicial `glpi`, senha `glpi` (troque no primeiro acesso).

> Sem Vagrant? Com Docker instalado, `docker compose up -d` sobe os mesmos containers direto no host, na porta 80.

## Comandos úteis

```bash
vagrant ssh          # entra na VM
docker ps            # containers em execução (dentro da VM)
docker compose logs  # logs dos serviços
vagrant destroy -f   # remove a VM e todos os recursos
```

## O que aprendi

- Provisionamento idempotente com shell script: rodar de novo não quebra o ambiente
- Persistência de aplicação e banco com volumes nomeados
- Parâmetros do MariaDB que o GLPI exige (isolamento READ-COMMITTED, InnoDB por tabela)
- Separar ambiente de teste do de produção sem custo de servidor

## Próximos passos

- Backup automatizado do banco e dos volumes
- Atualização assistida de versão do GLPI neste ambiente antes de aplicar em produção
- Plugin de inventário automático testado em laboratório

---

Projeto de laboratório de [Francisco Wellington](https://github.com/francisco-wellington) — infraestrutura que desenvolve.
