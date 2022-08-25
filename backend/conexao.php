<?php
$servername = "mysql-connection"; // Nome do serviço do MySQL no Kubernetes
$username = "root";
$password = "root";
$database = "meubanco";

// Criar conexão


$link = new mysqli($servername, $username, $password, $database);

/* check connection */
if (mysqli_connect_errno()) {
    printf("Connect failed: %s\n", mysqli_connect_error());
    exit();
}

?>
