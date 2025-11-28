<%-- 
    Document   : Consulta de produto para alterar
    Created on : 3 de nov. de 2025, 20:50:41
    Author     : Wagner
--%>

<%@page import="model.Produto"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Atualizar Produto</title>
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

                <h3 class="text-center mb-4"><i class="bi bi-pencil-square"></i> Atualizar Produto</h3>

                <%
                    ProdutoDAO prodDAO = new ProdutoDAO();
                    Produto prod = new Produto();

                    prod.setIdProduto(Integer.parseInt(request.getParameter("idProduto")));
                    prod = prodDAO.buscarId(prod);

                    if (prod == null) {
                %>

                    <div class="alert alert-danger text-center">
                        ❌ Erro! Produto não encontrado.
                    </div>

                <%  } else { %>

                <form action="prod_alt.jsp" method="post" class="row g-3">

                    <div class="col-md-4">
                        <label class="form-label">ID Produto</label>
                        <input type="number" class="form-control" name="id" value="<%= prod.getIdProduto() %>" readonly>
                    </div>

                    <div class="col-md-8">
                        <label class="form-label">Nome</label>
                        <input type="text" class="form-control" name="nome" value="<%= prod.getNome() %>">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Tamanho</label>
                        <input type="text" class="form-control" name="tamanho" value="<%= prod.getTamanho() %>">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Preço</label>
                        <input type="text" class="form-control" name="preco" value="<%= prod.getPreco() %>">
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Peso (kg)</label>
                        <input type="text" class="form-control" name="peso" value="<%= prod.getPeso() %>">
                    </div>

                    <div class="text-center mt-4">
                        <button type="submit" class="btn btn-success px-4">
                            <i class="bi bi-check-circle"></i> Salvar Alterações
                        </button>
                    </div>

                </form>

                <% } %>

            </div>
        </div>

    </div>

</body>
</html>

