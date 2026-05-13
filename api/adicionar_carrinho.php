<?php
include 'conexao.php';

$produto_id = $_POST['produto_id'];
$descricao = $_POST['descricao'];
$tamanho = $_POST['tamanho'];
$preco = $_POST['preco'];
$quantidade = $_POST['quantidade'];

$logo = null;

if(isset($_FILES['logo']) && $_FILES['logo']['error'] == 0){

    $ext = pathinfo($_FILES['logo']['name'], PATHINFO_EXTENSION);

    if($ext != "png"){
        echo json_encode(["ok"=>false, "erro"=>"Apenas PNG permitido"]);
        exit;
    }

    $logo = "uploads/" . time() . ".png";

    move_uploaded_file($_FILES['logo']['tmp_name'], "../" . $logo);
}

$sql = "INSERT INTO carrinho 
(produto_id, descricao, tamanho, preco, quantidade, logo)
VALUES 
('$produto_id', '$descricao', '$tamanho', '$preco', '$quantidade', '$logo')";

if($conn->query($sql)){
    echo json_encode(["ok"=>true]);
} else {
    echo json_encode(["ok"=>false, "erro"=>$conn->error]);
}
?>