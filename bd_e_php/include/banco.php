<?php
// classe que executa os comandos sql no banco

class Database {

    private $pdo;

    public function __construct(PDO $pdo) {
        $this->pdo = $pdo;
    }

    // insere um registro
    public function insert($tabela, $dados) {
        $colunas = implode(', ', array_keys($dados));
        $valores = ':' . implode(', :', array_keys($dados));
        $sql = "INSERT INTO `$tabela` ($colunas) VALUES ($valores)";
        $stmt = $this->pdo->prepare($sql);
        foreach ($dados as $chave => $valor) {
            $stmt->bindValue(':' . $chave, strip_tags($valor));
        }
        return $stmt->execute();
    }

    // busca todos os registros
    public function buscarTodos($tabela, $ordem = '') {
        $sql = "SELECT * FROM `$tabela` $ordem";
        $stmt = $this->pdo->prepare($sql);
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    // busca um registro pelo id
    public function buscarUm($tabela, $id) {
        $sql = "SELECT * FROM `$tabela` WHERE id = :id LIMIT 1";
        $stmt = $this->pdo->prepare($sql);
        $stmt->bindValue(':id', $id);
        $stmt->execute();
        return $stmt->fetch(PDO::FETCH_ASSOC);
    }

    // atualiza um registro pelo id
    public function update($tabela, $dados, $id) {
        $set = implode(', ', array_map(fn($k) => "`$k` = :$k", array_keys($dados)));
        $sql = "UPDATE `$tabela` SET $set WHERE id = :id";
        $stmt = $this->pdo->prepare($sql);
        foreach ($dados as $chave => $valor) {
            $stmt->bindValue(':' . $chave, strip_tags($valor));
        }
        $stmt->bindValue(':id', $id);
        return $stmt->execute();
    }

    // deleta um registro pelo id
    public function deletar($tabela, $id) {
        $sql = "DELETE FROM `$tabela` WHERE id = :id";
        $stmt = $this->pdo->prepare($sql);
        $stmt->bindValue(':id', $id);
        return $stmt->execute();
    }
}
