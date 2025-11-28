<%-- 
    Document   : logout
    Created on : 23 de nov. de 2025, 15:20:32
    Author     : Wagner Vianna
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Saindo...</title>
    <link href="../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
</head>
<body class="bg-light d-flex justify-content-center align-items-center vh-100">

<%
    // Finaliza a sessão do usuário
    session.invalidate();
%>

<div class="card shadow p-4 text-center" style="width: 380px;">
    <h4>Logout realizado!</h4>
    <p class="text-muted">Você foi desconectado com sucesso.</p>

    <a href="../index.html" class="btn btn-primary w-100 mt-3">Voltar ao Login</a>
</div>

</body>
</html>

