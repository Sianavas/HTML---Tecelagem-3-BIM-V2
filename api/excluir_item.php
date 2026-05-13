<?php
include 'conexao.php';

$data = json_decode(file_get_contents("php://input"));

$id = $data->id;

$sql = "DELETE FROM carrinho WHERE id='$id'";
$conn->query($sql);

echo json_encode(["ok"=>true]);
?>