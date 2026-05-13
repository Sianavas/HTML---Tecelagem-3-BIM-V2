<?php
$conn = new mysqli("localhost", "root", "", "tecelagem_db");

if($conn->connect_error){
    die("Erro conexão");
}
?>