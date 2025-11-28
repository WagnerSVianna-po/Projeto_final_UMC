<%-- 
    Document   : Cadastro de produto
    Created on : 13 de out. de 2025, 11:28:13
    Author     : Wagner
--%>

<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Cadastro de Produto</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
</head>
<body class="bg-light">

<div class="container py-5">
    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="card shadow-sm mx-auto" style="max-width: 700px;">
        <div class="card-body">

            <h3 class="text-center mb-4">Cadastro de Produto</h3>

            <%
                // Instanciando objeto
                Produto prod = new Produto();

                prod.setNome(request.getParameter("nome"));
                prod.setTamanho(request.getParameter("tamanho"));
                prod.setPreco(Double.parseDouble(request.getParameter("preco")));
                prod.setPeso(Double.parseDouble(request.getParameter("peso")));

                ProdutoDAO prodDAO = new ProdutoDAO();
                boolean resultado = prodDAO.cadastrar(prod);
            %>

            <!-- Dados cadastrados -->
            <div class="mb-4">
                <h5 class="mb-3">📦 Dados do Produto</h5>

                <p><strong>Nome:</strong> <%= prod.getNome() %></p>
                <p><strong>Tamanho:</strong> <%= prod.getTamanho() %></p>
                <p><strong>Preço:</strong> R$ <%= prod.getPreco() %></p>
                <p><strong>Peso:</strong> <%= prod.getPeso() %> kg</p>
            </div>


            <% if (resultado) { %>
                <div class="alert alert-success text-center" role="alert">
                    <i class="bi bi-check-circle-fill"></i>
                    Produto inserido com sucesso!
                </div>
            <% } else { %>
                <div class="alert alert-danger text-center" role="alert">
                    <i class="bi bi-x-circle-fill"></i>
                    ERRO! Produto não inserido.
                </div>
            <% } %>

        </div>
    </div>

</div>

</body>
</html>

