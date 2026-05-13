<?php
include "conexao.php";

/* lê o JSON enviado pelo fetch */
$data = json_decode(file_get_contents("php://input"));

/* valida se chegou algum dado */
if (!$data) {
    echo json_encode([
        "ok" => false,
        "erro" => "Nenhum dado recebido"
    ]);
    exit;
}

/* captura os campos */
$usuario = trim($data->usuario ?? "");
$senha   = trim($data->senha ?? "");

/* valida campos vazios */
if ($usuario == "" || $senha == "") {
    echo json_encode([
        "ok" => false,
        "erro" => "Preencha todos os campos"
    ]);
    exit;
}

/* verifica se usuário já existe */
$check = $conn->prepare("SELECT id FROM usuarios WHERE usuario=?");
$check->bind_param("s", $usuario);
$check->execute();

$res = $check->get_result();

if ($res->num_rows > 0) {
    echo json_encode([
        "ok" => false,
        "erro" => "Usuário já existe"
    ]);
    exit;
}

/* criptografa senha */
$hash = password_hash($senha, PASSWORD_DEFAULT);

/* insere no banco */
$sql = $conn->prepare(
    "INSERT INTO usuarios (usuario, senha)
     VALUES (?, ?)"
);

$sql->bind_param("ss", $usuario, $hash);

if ($sql->execute()) {
    echo json_encode([
        "ok" => true
    ]);
} else {
    echo json_encode([
        "ok" => false,
        "erro" => "Erro ao cadastrar usuário"
    ]);
}
?>