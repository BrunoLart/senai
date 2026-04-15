<?php
// mostra todos os clientes cadastrados

include_once('config.php');

$clientes = $db->buscarTodos('dadoscliente', 'ORDER BY id DESC');
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Clientes</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-5">

  <div class="d-flex justify-content-between mb-3">
    <h2>Clientes</h2>
    <a href="cadastrar.php" class="btn btn-success">+ Novo Cliente</a>
  </div>

  <?php if (isset($_GET['msg']) && $_GET['msg'] == 'ok'): ?>
    <div class="alert alert-success">operacao realizada com sucesso!</div>
  <?php endif; ?>

  <table class="table table-striped table-bordered">
    <thead class="thead-dark">
      <tr>
        <th>#</th>
        <th>Nome</th>
        <th>E-mail</th>
        <th>Telefone</th>
        <th>Data</th>
        <th>Acoes</th>
      </tr>
    </thead>
    <tbody>
      <?php if (empty($clientes)): ?>
        <tr>
          <td colspan="6" class="text-center">nenhum cliente cadastrado</td>
        </tr>
      <?php else: ?>
        <?php foreach ($clientes as $c): ?>
          <tr>
            <td><?= $c['id'] ?></td>
            <td><?= htmlspecialchars($c['nome']) ?></td>
            <td><?= htmlspecialchars($c['email']) ?></td>
            <td><?= htmlspecialchars($c['telefone']) ?></td>
            <td><?= date('d/m/Y H:i', strtotime($c['dt'])) ?></td>
            <td>
              <a href="editar.php?id=<?= $c['id'] ?>" class="btn btn-primary btn-sm">Editar</a>
              <a href="excluir.php?id=<?= $c['id'] ?>"
                 class="btn btn-danger btn-sm"
                 onclick="return confirm('deseja excluir este cliente?')">
                Excluir
              </a>
            </td>
          </tr>
        <?php endforeach; ?>
      <?php endif; ?>
    </tbody>
  </table>

</div>

<script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
