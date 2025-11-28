<%-- 
    Document   : Alterar produto
    Created on : 3 de nov. de 2025, 20:50:10
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Atualização de Produto</title>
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

    <div class="container py-5">

        <div class="card shadow-sm">
            <div class="card-body">

                <h3 class="text-center mb-4">
                    <i class="bi bi-arrow-repeat"></i> Atualização de Produto
                </h3>

                <%
                    Produto prod = new Produto();
                    ProdutoDAO prodDAO = new ProdutoDAO();

                    prod.setIdProduto(Integer.parseInt(request.getParameter("id")));
                    prod.setNome(request.getParameter("nome"));
                    prod.setTamanho(request.getParameter("tamanho"));
                    prod.setPreco(Double.parseDouble(request.getParameter("preco")));
                    prod.setPeso(Double.parseDouble(request.getParameter("peso")));

                    boolean sucesso = prodDAO.alterar(prod);
                %>

                <div class="mb-4">
                    <p><strong>Nome:</strong> <%= prod.getNome() %></p>
                    <p><strong>Tamanho:</strong> <%= prod.getTamanho() %></p>
                    <p><strong>Preço:</strong> R$ <%= prod.getPreco() %></p>
                    <p><strong>Peso:</strong> <%= prod.getPeso() %> kg</p>
                </div>

                <% if (sucesso) { %>
                    <div class="alert alert-success text-center">
                        <i class="bi bi-check-circle-fill"></i> Produto alterado com sucesso!
                    </div>
                <% } else { %>
                    <div class="alert alert-danger text-center">
                        <i class="bi bi-x-circle-fill"></i> ERRO! O produto não pôde ser alterado.
                    </div>
                <% } %>

                <div class="text-center mt-4">
                    <a href="../consultarProd/prodConsultaGeral.jsp" class="btn btn-primary">
                        <i class="bi bi-arrow-left"></i> Voltar para a lista
                    </a>
                </div>

            </div>
        </div>

    </div>

</body>
</html>

