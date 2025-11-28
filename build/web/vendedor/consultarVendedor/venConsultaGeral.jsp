<%-- 
    Document   : Alterar vendedor
    Created on : 3 de nov. de 2025, 20:50:10
    Author     : MathO
--%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page import="java.util.List"%>
<%@page import="model.Vendedor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Lista de Vendedores</title>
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


        <h2 class="text-center mb-4">
            <i class="bi bi-people"></i> Lista de Vendedores
        </h2>

        <%
            VendedorDAO venDAO = new VendedorDAO();
            List<Vendedor> lst = venDAO.consultaGeral();
        %>

        <div class="table-responsive">
            <table class="table table-striped table-hover table-bordered shadow-sm">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Email</th>
                        <th>Telefone</th>
                        <th class="text-center">Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Vendedor v : lst) { %>
                    <tr>
                        <td><%= v.getIdVendedor() %></td>
                        <td><%= v.getNome() %></td>
                        <td><%= v.getEmail() %></td>
                        <td><%= v.getTelefone() %></td>

                        <td class="text-center">
                            <a href="../alterarVendedor/ven_cons_alt.jsp?idVendedor=<%= v.getIdVendedor() %>" 
                               class="btn btn-sm btn-primary">
                                <i class="bi bi-pencil-square"></i> Editar
                            </a>
                            <a href="../excluirCliente/deletar.jsp?idVendedor=<%= v.getIdVendedor() %>" 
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

</body>
</html>
