<?php
// edita um cliente existente

include_once('config.php');

$id   = isset($_GET['id']) ? (int) $_GET['id'] : 0;
$erro = '';

// busca o cliente pelo id
$cliente = $db->buscarUm('dadoscliente', $id);

// se nao encontrar volta para a lista
if (!$cliente) {
    header('Location: listar.php');
    exit;
}

// verifica se o formulario foi enviado
if (isset($_POST['salvar'])) {

    $nome     = $_POST['nome'];
    $email    = $_POST['email'];
    $telefone = $_POST['telefone'];

    if (empty($nome) || empty($email) || empty($telefone)) {
        $erro = 'preencha todos os campos.';
    } else {
        $dados = [
            'nome'     => $nome,
            'email'    => $email,
            'telefone' => $telefone,
        ];

        // atualiza no banco e redireciona
        $db->update('dadoscliente', $dados, $id);
        header('Location: listar.php?msg=ok');
        exit;
    }

    // mantém os dados digitados no formulário em caso de erro
    $cliente['nome']     = $nome;
    $cliente['email']    = $email;
    $cliente['telefone'] = $telefone;
}
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Editar Cliente</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-5">
  <div class="row justify-content-center">
    <div class="col-md-6">

      <div class="d-flex justify-content-between mb-3">
        <h2>Editar Cliente</h2>
        <a href="listar.php" class="btn btn-secondary">Voltar</a>
      </div>

      <?php if ($erro): ?>
        <div class="alert alert-danger"><?= $erro ?></div>
      <?php endif; ?>

      <form method="POST" action="editar.php?id=<?= $id ?>">
        <div class="form-group">
          <label>Nome</label>
          <input type="text" name="nome" class="form-control"
                 value="<?= htmlspecialchars($cliente['nome']) ?>">
        </div>
        <div class="form-group">
          <label>E-mail</label>
          <input type="email" name="email" class="form-control"
                 value="<?= htmlspecialchars($cliente['email']) ?>">
        </div>
        <div class="form-group">
          <label>Telefone</label>
          <input type="text" name="telefone" class="form-control"
                 value="<?= htmlspecialchars($cliente['telefone']) ?>">
        </div>
        <button type="submit" name="salvar" class="btn btn-primary btn-block">Salvar</button>
      </form>

    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
