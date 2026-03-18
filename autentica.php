<?php   
 //Habilita gerenciamento de sessoes
 session_start();  
 //Efetua conexão com banco de dados
include_once "conexaoBanco.php"; 

if (!empty($_POST) AND (empty($_POST['email']) OR empty($_POST['senha']))){
	function myAlert($msg, $url){
    echo '<script language="javascript">alert("'.$msg.'");</script>';
    echo "<script>document.location = '$url'</script>";
  }
  myAlert("Usuario ou Senha incorretos! Verifique os dados inseridos!", "index.html");
exit; 
} 
 
//Recebe os dados enviados da login.php
 $email = $_POST['email'];
 $senha = $_POST['senha']; 
 //Montagem da instrução SQL que checa usuário e senha no banco
 $sql = "select * from user_login where email ='$email' and senha ='$senha'";
 //Executa a instrução SQL no banco de dados
  $resultado = mysqli_query($conexao, $sql);

 //Verifica o numero de linhas retornadas
  $linhas = mysqli_num_rows($resultado);
  //Direciona o usuário ao menu de opções  
  if($linhas==0){
  	function myAlert($msg, $url){
    echo '<script language="javascript">alert("'.$msg.'");</script>';
    echo "<script>document.location = '$url'</script>";
  }
  myAlert("Usuario ou Senha incorretos! Verifique os dados inseridos!", "index.html");
   }
  else{
  $_SESSION["autenticado"]="rfc822_allowed";
  $_SESSION["email"]=$email;
  header("Location: /album-rtl/home.html");} 
  ?> 