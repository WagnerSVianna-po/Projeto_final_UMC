<%-- 
    Document   : deletar
    Created on : 18 de nov. de 2025, 21:39:04
    Author     : MathO
--%>

<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Excluir Vendedor</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" />
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">

    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="card shadow p-4 text-center" style="width: 450px;">
        <h4 class="mb-3">Excluir Vendedor</h4>

        <%
            int id = Integer.parseInt(request.getParameter("idVendedor"));
            VendedorDAO venDAO = new VendedorDAO();

            try {
                if (venDAO.excluir(id)) {
        %>
                <div class="alert alert-success">Vendedor excluído com sucesso!</div>
        <%
                } else {
        %>
                <div class="alert alert-danger">Erro ao excluir vendedor!</div>
        <%
                }
            } catch (Exception e) {
        %>
                <div class="alert alert-danger">Falha no banco: <%= e.getMessage() %></div>
        <%
            }
        %>

        <a href="../consultarVendedor/venConsultaGeral.jsp" 
           class="btn btn-primary mt-3">
           Voltar
        </a>
    </div>

    <script src="../../assets2/js/bootstrap.bundle.min.js"></script>
</body>
</html>
