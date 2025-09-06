// src/index.php

<?php
// --- Conexão com o banco de dados MySQL ---
$host = '127.0.0.1';     // '127.0.0.1' ou 'localhost' significa "o banco de dados está nesta mesma máquina/contêiner".
$db   = 'clientesdb';    // O nome do banco que criamos no init.sql.
$user = 'user';          // O usuário que criamos no init.sql.
$pass = 'pass';          // A senha que criamos no init.sql.

// A "String de Conexão" (DSN) - é como um endereço completo para o PHP encontrar o banco.
$dsn = "mysql:host=$host;dbname=$db;charset=utf8mb4";

try {
    // Tenta criar a conexão.
    $conn = new PDO($dsn, $user, $pass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // --- Busca dos dados ---
    $stmt = $conn->query("SELECT Id_Cliente, Nome, Endereco, Cidade, Telefone FROM Clientes");

    // --- Exibição em HTML (código idêntico ao da aula, apenas para visualização) ---
    echo "<!DOCTYPE html><html><head><title>Lista de Clientes</title><style>body{font-family:Arial,sans-serif;background-color:#f5f5f5}table{border-collapse:collapse;width:80%;margin:20px auto;background-color:white;box-shadow:0 0 8px rgba(0,0,0,0.1)}th{background-color:#007BFF;color:white;padding:10px;text-align:left}td{padding:10px;border-bottom:1px solid #ddd}tr:nth-child(even){background-color:#f2f2f2}h2{text-align:center}</style></head><body>";
    echo "<h2>Lista de Clientes</h2><table><tr><th>ID</th><th>Nome</th><th>Endereço</th><th>Cidade</th><th>Telefone</th></tr>";
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        echo "<tr><td>{$row['Id_Cliente']}</td><td>{$row['Nome']}</td><td>{$row['Endereco']}</td><td>{$row['Cidade']}</td><td>{$row['Telefone']}</td></tr>";
    }
    echo "</table></body></html>";

} catch (PDOException $e) {
    // Se a conexão falhar, mostra uma mensagem de erro.
    die("Erro ao conectar com o banco de dados: " . $e->getMessage());
}
?>