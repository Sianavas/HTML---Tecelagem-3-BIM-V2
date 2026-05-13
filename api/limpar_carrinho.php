<?php
include 'conexao.php';

$conn->query("DELETE FROM carrinho");

echo json_encode(["ok"=>true]);
?>