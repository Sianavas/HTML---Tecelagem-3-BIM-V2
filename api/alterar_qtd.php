<?php
include 'conexao.php';

$data = json_decode(file_get_contents("php://input"));

$id = $data->id;
$qtd = $data->quantidade;

$sql = "UPDATE carrinho SET quantidade='$qtd' WHERE id='$id'";
$conn->query($sql);

echo json_encode(["ok"=>true]);
?>