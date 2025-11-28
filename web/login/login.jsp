<%-- 
    Document   : login
    Created on : 21 de out. de 2025, 21:13:39
    Author     : Matheus
--%>

<%@page import="model.DAO.loginDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Login - Sistema</title>
    <link href="../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <div class="card shadow p-4" style="width: 380px;">
        <h3 class="text-center mb-4">Acessar Sistema</h3>

        <%
            loginDAO logDAO = new loginDAO();

            String login = request.getParameter("login");
            String senha = request.getParameter("senha");

            if (login != null && senha != null) {

                if (logDAO.logar(login, senha)) {
                    session.setAttribute("autorizado", "sim");
        %>
                    <div class="alert alert-success text-center">Acesso Permitido!</div>
                    <script> window.location.href="../iframe_principal.jsp"; </script>
        <%
                } else {
                    session.setAttribute("autorizado", "não");
        %>
                    <div class="alert alert-danger text-center">Acesso Negado!</div>

                    <div class="text-center mt-3">
                        <a href="../index.html" class="btn btn-outline-secondary btn-sm me-2">
                            Voltar
                        </a>

                        <a href="cadastro_usuario.html" class="btn btn-primary btn-sm">
                            Cadastrar-se
                        </a>
                    </div>
        <%
                }
            }
        %>

    </div>

    <script src="../assets2/js/bootstrap.bundle.min.js"></script>
</body>
</html>
