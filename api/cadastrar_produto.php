<?php
include 'conexao.php';

$data = json_decode(file_get_contents("php://input"));

$sql = "INSERT INTO produtos (codigo, tipo, descricao, tamanho, preco)
VALUES ('$data->codigo', '$data->tipo', '$data->descricao', '$data->tamanho', '$data->preco')";

if($conn->query($sql) === TRUE){
    echo json_encode(["ok"=>true]);
} else {
    echo json_encode(["ok"=>false]);
}
?>