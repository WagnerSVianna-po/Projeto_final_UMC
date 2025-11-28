<%-- 
    Document   : Alterar vendedor
    Created on : 3 de nov. de 2025, 20:50:10
    Author     : MathO
--%>

<%@page import="model.DAO.VendedorDAO"%>
<%@page import="model.Vendedor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Resultado da Atualização</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
</head>

<body class="bg-light">
    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="container py-5 d-flex justify-content-center">

        <div class="card shadow-sm" style="max-width: 600px; width: 100%;">
            <div class="card-body">

                <h3 class="text-center mb-4">
                    <i class="bi bi-person-gear"></i> Atualização de Vendedor
                </h3>

                <%
                    Vendedor ven = new Vendedor();
                    VendedorDAO venDAO = new VendedorDAO();

                    ven.setIdVendedor(Integer.parseInt(request.getParameter("id")));
                    ven.setNome(request.getParameter("nome"));
                    ven.setEmail(request.getParameter("email"));
                    ven.setTelefone(request.getParameter("telefone"));

                    boolean sucesso = venDAO.alterar(ven);
                %>

                <div class="mb-4">
                    <p><strong>Nome:</strong> <%= ven.getNome() %></p>
                    <p><strong>Email:</strong> <%= ven.getEmail() %></p>
                    <p><strong>Telefone:</strong> <%= ven.getTelefone() %></p>
                </div>

                <% if (sucesso) { %>
                    <div class="alert alert-success text-center">
                        <i class="bi bi-check-circle-fill"></i> Vendedor alterado com sucesso!
                    </div>
                <% } else { %>
                    <div class="alert alert-danger text-center">
                        <i class="bi bi-x-circle-fill"></i> ERRO! O vendedor não pôde ser atualizado.
                    </div>
                <% } %>

                <div class="text-center mt-4">
                    <a href="../consultarVendedor/venConsultaGeral.jsp" class="btn btn-primary">
                        <i class="bi bi-arrow-left"></i> Voltar para a lista
                    </a>
                </div>

            </div>
        </div>

    </div>

</body>
</html>
