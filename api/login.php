<?php
session_start();
include "conexao.php";

$data = json_decode(file_get_contents("php://input"));

$usuario = $data->usuario;
$senha   = $data->senha;

$sql = $conn->prepare("SELECT * FROM usuarios WHERE usuario=?");
$sql->bind_param("s",$usuario);
$sql->execute();

$res = $sql->get_result();

if($res->num_rows > 0){

    $user = $res->fetch_assoc();

    if(password_verify($senha, $user['senha'])){
        $_SESSION['usuario'] = $user['usuario'];

        echo json_encode(["ok"=>true]);
        exit;
    }
}

echo json_encode(["ok"=>false]);
?>