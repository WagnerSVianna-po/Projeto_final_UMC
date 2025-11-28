<%-- 
    Document   : consultaNome
    Created on : 7 de nov. de 2025, 21:08:59
    Author     : Wagner Vianna
--%>

<%@page import="model.Cliente"%>
<%@page import="java.util.List"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consultar Cliente</title>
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

        <div class="card shadow-sm mx-auto" style="max-width: 600px;">
            <div class="card-body">
                <h3 class="text-center mb-4">Consultar Cliente</h3>

                <form action="consultaNome.jsp" method="post" class="row g-3">

                    <div class="col-12">
                        <label class="form-label">Nome do Cliente</label>
                        <input type="text" name="nome" class="form-control" placeholder="Digite o nome">
                    </div>

                    <div class="col-12 text-center">
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-search"></i> Consultar
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <%
            String nomePesq = request.getParameter("nome");

            if (nomePesq != null && !nomePesq.trim().isEmpty()) {

                ClienteDAO cliDAO = new ClienteDAO();
                Cliente cli = new Cliente();
                cli.setNome(nomePesq);

                List<Cliente> lst = cliDAO.consultaNome(cli);
        %>

        <div class="mt-5">
            <h4>Resultados da pesquisa:</h4>

            <% if (lst.isEmpty()) { %>

                <div class="alert alert-warning mt-3">
                    Nenhum cliente encontrado para "<strong><%= nomePesq %></strong>".
                </div>

            <% } else { %>

            <div class="table-responsive mt-3">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Nome</th>
                            <th>Empresa</th>
                            <th>Fantasia</th>
                            <th>CNPJ</th>
                            <th>Ação</th>
                        </tr>
                    </thead>
                    <tbody>

                    <% for (Cliente c : lst) { %>
                        <tr>
                            <td><%= c.getNome() %></td>
                            <td><%= c.getEmpresa() %></td>
                            <td><%= c.getFantasia() %></td>
                            <td><%= c.getCnpj() %></td>
                            <td>
                                <a href="cadastroPedido.jsp?idCliente=<%= c.getIdCliente() %>" 
                                   class="btn btn-success btn-sm">
                                    <i class="bi bi-cart-plus"></i> Fazer Pedido
                                </a>
                            </td>
                        </tr>
                    <% } %>

                    </tbody>
                </table>
            </div>

            <% } } %>

        </div>

    </div>
<script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>
