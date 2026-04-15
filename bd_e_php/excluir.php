<?php
// exclui um cliente pelo id e volta para a lista

include_once('config.php');

$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

if ($id > 0) {
    $db->deletar('dadoscliente', $id);
}

header('Location: listar.php?msg=ok');
exit;
