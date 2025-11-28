<%-- 
    Document   : Consulta geral de produtos
    Created on : 13 de out. de 2025, 12:51:06
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Lista de Produtos</title>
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

                <h3 class="text-center mb-4">📦 Lista de Produtos</h3>

                <%
                    ProdutoDAO prodDAO = new ProdutoDAO();
                    List<Produto> lst = prodDAO.consultaGeral();
                %>

                <div class="table-responsive mt-3">
                    <table class="table table-striped table-bordered align-middle text-center">
                        <thead class="table-dark">
                            <tr>
                                <th>ID</th>
                                <th>Nome</th>
                                <th>Tamanho</th>
                                <th>Preço</th>
                                <th>Peso</th>
                                <th>Ações</th>
                            </tr>
                        </thead>

                        <tbody>
                            <% for (Produto p : lst) { %>
                                <tr>
                                    <td><%= p.getIdProduto() %></td>
                                    <td><%= p.getNome() %></td>
                                    <td><%= p.getTamanho() %></td>
                                    <td>R$ <%= p.getPreco() %></td>
                                    <td><%= p.getPeso() %> kg</td>
                                    <td>
                                        <a 
                                            href="../alterarProduto/prod_cons_alt.jsp?idProduto=<%= p.getIdProduto() %>" 
                                            class="btn btn-sm btn-warning">
                                            <i class="bi bi-pencil-square"></i> Editar
                                        </a>
                                        <a 
                                            href="../excluirProduto/deletar.jsp?idProduto=<%= p.getIdProduto() %>" 
                                            class="btn btn-sm btn-danger">
                                            <i class="bi bi-trash "></i> Excluir
                                        </a>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

            </div>
        </div>

    </div>

</body>
</html>

