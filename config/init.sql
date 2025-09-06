-- config/init.sql

-- 1. Cria o banco de dados chamado "clientesdb", mas só se ele ainda não existir.
CREATE DATABASE IF NOT EXISTS clientesdb;

-- 2. Informa ao MySQL que todos os comandos a seguir devem ser executados dentro de "clientesdb".
USE clientesdb;

-- 3. Cria a tabela "Clientes" para armazenar nossos dados.
CREATE TABLE IF NOT EXISTS Clientes (
    Id_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Endereco VARCHAR(255),
    Cidade VARCHAR(100),
    Telefone VARCHAR(20)
);

-- 4. Insere alguns clientes na tabela para termos o que exibir.
INSERT INTO Clientes (Nome, Endereco, Cidade, Telefone) VALUES
('Ana Silva', 'Rua das Flores, 123', 'São Paulo', '(11) 98765-4321'),
('Bruno Costa', 'Av. Principal, 456', 'Barretos', '(17) 91234-5678'),
('Carla Dias', 'Praça Central, 789', 'Ribeirão Preto', '(16) 99999-8888');

-- 5. Cria um usuário específico para nossa aplicação acessar este banco. (É uma boa prática de segurança).
CREATE USER 'user'@'localhost' IDENTIFIED BY 'pass';
GRANT ALL PRIVILEGES ON clientesdb.* TO 'user'@'localhost';
FLUSH PRIVILEGES;