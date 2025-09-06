# start.sh ATUALIZADO

#!/bin/bash

# Trocamos "mysql" por "mariadb", que é o nome correto do serviço nesta imagem
echo "Iniciando MariaDB..."
service mariadb start

sleep 15

echo "Configurando o banco de dados..."
mysql < /config/init.sql

echo "Iniciando Apache..."
apache2-foreground