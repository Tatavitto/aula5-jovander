# Projeto: Aplicação PHP com Apache e MySQL em um Contêiner Docker

Este projeto demonstra a containerização de uma aplicação web PHP completa, utilizando uma única imagem Docker que inclui o servidor web Apache e o banco de dados MySQL.

## Descrição

A aplicação consiste em uma página PHP simples que se conecta a um banco de dados MySQL para listar clientes. [cite_start]Todo o ambiente (Apache, PHP, MySQL) é provisionado e executado dentro de um contêiner Docker, facilitando a distribuição e execução em qualquer ambiente que tenha o Docker instalado. [cite: 946, 947, 908, 909]

[cite_start]Um Volume Docker é utilizado para garantir a persistência dos dados do MySQL. [cite: 1143]

## Como Executar

### Pré-requisitos

- [cite_start]Docker Desktop instalado e em execução. [cite: 1056, 1057, 1058, 1059, 1060, 1061]

### Opção 1: Construindo a Imagem Localmente

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/Tatavitto/aula5-jovander.git](https://github.com/Tatavitto/aula5-jovander.git)
    cd aula5-jovander
    ```

2.  **Construa a imagem Docker:**
    ```bash
    docker build -t meu-app-php .
    ```

3.  **Execute o contêiner:**
    ```bash
    docker run -d -p 8080:80 --name meu-container-php -v dados-mysql:/var/lib/mysql meu-app-php
    ```

### Opção 2: Utilizando a Imagem do Docker Hub

1.  **Baixe e execute a imagem diretamente do Docker Hub:**
    ```bash
    docker run -d -p 8080:80 --name meu-container-php -v dados-mysql:/var/lib/mysql tatavitto/aula5-jovander:latest
    ```

## Acessando a Aplicação

Após executar o contêiner, abra seu navegador e acesse:
[http://localhost:8080](http://localhost:8080)

Você verá a lista de clientes sendo exibida.

## Repositório no Docker Hub

A imagem Docker utilizada neste projeto está disponível publicamente no Docker Hub:

**[https://hub.docker.com/r/tatavitto/aula5-jovander](https://hub.docker.com/r/tatavitto/aula5-jovander)**