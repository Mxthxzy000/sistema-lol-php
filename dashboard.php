<?php
session_start();
require_once 'conexao.php';

/* 
    ACESSO APENAS PARA USUÁRIOS LOGADOS
 */
if (!isset($_SESSION['usuario_id'])) {
    header('Location: index.php');
    exit;
}

/* 
    PREVENÇÃO DO BOTÃO VOLTAR APÓS LOGOUT
 */
header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Cache-Control: post-check=0, pre-check=0", false);
header("Pragma: no-cache");
header("Expires: 0");

$usuario_id   = $_SESSION['usuario_id'];
$usuario_nome = $_SESSION['usuario_nome'];

/* Validar se o usuário ainda existe */
$stmt = $pdo->prepare("SELECT id FROM usuarios WHERE id = :id");
$stmt->execute(['id' => $usuario_id]);
if (!$stmt->fetch()) {
    session_destroy();
    header('Location: index.php');
    exit;
}

$mensagem = '';
$tipo_mensagem = '';

/* 
    ADICIONAR CAMPEÃO
 */
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['campeao_id'])) {
    $campeao_id = filter_input(INPUT_POST, 'campeao_id', FILTER_SANITIZE_NUMBER_INT);

    if ($campeao_id) {

        /* Verificar se campeão existe */
        $stmt = $pdo->prepare("SELECT id FROM campeoes WHERE id = :id");
        $stmt->execute(['id' => $campeao_id]);

        if (!$stmt->fetch()) {
            $mensagem = 'Campeão não encontrado!';
            $tipo_mensagem = 'error';
        } else {

            /* Verificar duplicidade */
            $stmt = $pdo->prepare("
                SELECT id FROM usuario_campeoes 
                WHERE usuario_id = :usuario_id AND campeao_id = :campeao_id
            ");
            $stmt->execute([
                'usuario_id' => $usuario_id,
                'campeao_id' => $campeao_id
            ]);

            if ($stmt->fetch()) {
                $mensagem = 'Você já adicionou este campeão!';
                $tipo_mensagem = 'warning';
            } else {
                try {
                    $stmt = $pdo->prepare("
                        INSERT INTO usuario_campeoes (usuario_id, campeao_id) 
                        VALUES (:usuario_id, :campeao_id)
                    ");
                    $stmt->execute([
                        'usuario_id' => $usuario_id,
                        'campeao_id' => $campeao_id
                    ]);

                    $mensagem = 'Campeão adicionado com sucesso!';
                    $tipo_mensagem = 'success';
                } catch (PDOException $e) {
                    $mensagem = 'Erro ao adicionar campeão!';
                    $tipo_mensagem = 'error';
                }
            }
        }
    }
}

/* 
    REMOVER CAMPEÃO
 */
if (isset($_GET['remover'])) {
    $relacao_id = filter_input(INPUT_GET, 'remover', FILTER_SANITIZE_NUMBER_INT);

    $stmt = $pdo->prepare("
        DELETE FROM usuario_campeoes 
        WHERE id = :id AND usuario_id = :usuario_id
    ");
    if ($stmt->execute([
        'id' => $relacao_id,
        'usuario_id' => $usuario_id
    ])) {
        $mensagem = 'Campeão removido com sucesso!';
        $tipo_mensagem = 'success';
    }
}

/* 
    BUSCAR CAMPEÕES DO USUÁRIO
 */
$stmt = $pdo->prepare("
    SELECT 
        uc.id AS relacao_id,
        c.nome,
        c.role,
        c.dificuldade
    FROM usuario_campeoes uc
    INNER JOIN campeoes c ON uc.campeao_id = c.id
    WHERE uc.usuario_id = :usuario_id
    ORDER BY c.nome
");
$stmt->execute(['usuario_id' => $usuario_id]);
$meus_campeoes = $stmt->fetchAll(PDO::FETCH_ASSOC);

/* 
    BUSCAR TODOS OS CAMPEÕES (SELECT)
 */
$stmt = $pdo->query("SELECT id, nome FROM campeoes ORDER BY nome");
$todos_campeoes = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - League of Legends</title>
    <meta name="viewport" content="width=device-width, initial-scale=0">
    <link rel="stylesheet" href="style.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
<div class="dashboard-container">

    <header class="dashboard-header">
        <h1>Bem-vindo, <?php echo htmlspecialchars($usuario_nome); ?>!</h1>
        <a href="logout.php" class="btn btn-logout">Sair</a>
    </header>

    <main class="dashboard-content">

        <!-- ADICIONAR CAMPEÃO -->
        <section class="add-champion">
            <h2>Adicionar Campeão</h2>
            <form method="POST" class="form-inline">
                <select name="campeao_id" required>
                    <option value="">Selecione um campeão</option>
                    <?php foreach ($todos_campeoes as $campeao): ?>
                        <option value="<?php echo $campeao['id']; ?>">
                            <?php echo htmlspecialchars($campeao['nome']); ?>
                        </option>
                    <?php endforeach; ?>
                </select>
                <button type="submit" class="btn btn-primary">Adicionar</button>
            </form>
        </section>

        <!-- TABELA -->
        <section class="my-champions">
            <h2>Campeões que eu jogo</h2>

            <?php if (empty($meus_campeoes)): ?>
                <p class="empty-message">Você ainda não adicionou nenhum campeão.</p>
            <?php else: ?>
                <div class="table-responsive">
                    <table>
                        <thead>
                        <tr>
                            <th>Nome</th>
                            <th>Role</th>
                            <th>Dificuldade</th>
                            <th>Ações</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($meus_campeoes as $campeao): ?>

                            <?php
                            /* NORMALIZAÇÃO DEFINITIVA DA DIFICULDADE */
                            $classe_dificuldade = $campeao['dificuldade'];
                            $classe_dificuldade = strtolower(trim($classe_dificuldade));
                            
/* Mapeamento manual para evitar problemas com iconv */
                            $mapa_acentos = [
                                'média' => 'media',
                                'médio' => 'media',
                                'medio' => 'media',
                                'fácil' => 'facil',
                                'difícil' => 'dificil',
                                'dificil' => 'dificil',
                                'facil' => 'facil',
                                'media' => 'media'
                            ];
                            
                            $classe_dificuldade = $mapa_acentos[$classe_dificuldade] ?? preg_replace('/[^a-z]/', '', $classe_dificuldade);
                            ?>

                            <tr>
                                <td><?php echo htmlspecialchars($campeao['nome']); ?></td>
                                <td><?php echo htmlspecialchars($campeao['role']); ?></td>
                                <td>
                                    <span class="difficulty difficulty-<?php echo $classe_dificuldade; ?>">
                                        <?php echo htmlspecialchars($campeao['dificuldade']); ?>
                                    </span>
                                </td>
                                <td>
                                    <a href="#"
                                       class="btn btn-danger btn-small"
                                       onclick="confirmarRemocao(
                                           <?php echo $campeao['relacao_id']; ?>,
                                           '<?php echo htmlspecialchars($campeao['nome']); ?>'
                                       )">
                                        Remover
                                    </a>
                                </td>
                            </tr>

                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </section>

    </main>
</div>

<script>
    if (window.history.replaceState) {
        window.history.replaceState(null, null, window.location.href);
    }

    function confirmarRemocao(id, nome) {
        Swal.fire({
            title: 'Remover Campeão?',
            text: `Deseja remover ${nome} da sua lista?`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#c89b3c',
            cancelButtonColor: '#555',
            confirmButtonText: 'Sim, remover!',
            cancelButtonText: 'Cancelar'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = `dashboard.php?remover=${id}`;
            }
        });
    }

    <?php if ($mensagem): ?>
    Swal.fire({
        icon: '<?php echo $tipo_mensagem; ?>',
        title: '<?php echo $tipo_mensagem === 'success' ? 'Sucesso!' : ($tipo_mensagem === 'warning' ? 'Atenção!' : 'Erro!'); ?>',
        text: '<?php echo $mensagem; ?>',
        confirmButtonColor: '#c89b3c'
    });
    <?php endif; ?>
</script>

</body>
</html>
