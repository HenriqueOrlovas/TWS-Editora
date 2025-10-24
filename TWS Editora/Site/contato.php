<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $nome = trim($_POST["nome"]);
    $email = trim($_POST["email"]);
    $mensagem = trim($_POST["mensagem"]);

    
    $destinatario = "luizamacielalves01@gmail.com";
    $assunto = "Nova mensagem de contato do site Editora";

    $conteudo = "Nome: $nome\n";
    $conteudo .= "E-mail: $email\n\n";
    $conteudo .= "Mensagem:\n$mensagem\n";

    $cabecalhos = "From: $email\r\n";
    $cabecalhos .= "Reply-To: $email\r\n";
    $cabecalhos .= "Content-Type: text/plain; charset=UTF-8\r\n";

    if (mail($destinatario, $assunto, $conteudo, $cabecalhos)) {
        echo "<script>alert('Mensagem enviada com sucesso!'); window.location.href='contato.html';</script>";
    } else {
        echo "<script>alert('Erro ao enviar. Tente novamente mais tarde.'); window.location.href='contato.html';</script>";
    }
} else {
    header("Location: contato.html");
    exit;
}
?>
