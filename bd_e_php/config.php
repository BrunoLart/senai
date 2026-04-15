<?php
// configuracoes de conexao com o banco

define('DB_NOME',  'cliente');
define('DB_USER',  'root');
define('DB_SENHA', '');          // no xampp padrao a senha e vazia
define('DB_HOST',  'localhost');

// dsn informa qual banco usar e onde ele esta
$dsn = "mysql:dbname=" . DB_NOME . ";host=" . DB_HOST . ";charset=utf8mb4";

try {
    $pdo = new PDO($dsn, DB_USER, DB_SENHA);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // carrega a classe banco e cria o objeto $db
    require_once __DIR__ . '/include/banco.php';
    $db = new Database($pdo);

} catch (PDOException $e) {
    die("erro de conexao: " . $e->getMessage());
}
