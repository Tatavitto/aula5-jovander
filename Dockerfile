# Dockerfile ATUALIZADO

FROM php:8.2-apache

RUN apt-get update && apt-get install -y \
    default-mysql-server \
    # Adicionamos o dos2unix para corrigir o problema de formato de arquivo Windows/Linux
    dos2unix \
    && docker-php-ext-install pdo_mysql

COPY src/ /var/www/html/
COPY config/ /config/
COPY start.sh /usr/local/bin/start.sh

# Esta nova linha converte o start.sh para o formato Linux, resolvendo os erros de '\r'
RUN dos2unix /usr/local/bin/start.sh

EXPOSE 80

CMD ["start.sh"]