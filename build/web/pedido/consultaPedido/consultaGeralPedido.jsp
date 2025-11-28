<%-- 
    Document   : pedidoConsultaGeral
    Created on : 3 de nov. de 2025, 20:43:09
    Author     : Wagner Vianna
--%>

<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.PedidoDAO"%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Consulta de Pedidos</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
</head>

<body class="bg-light p-4">
    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="container">

        <h2 class="text-center mb-4">Lista de Pedidos</h2>

        <%
            PedidoDAO pedDAO = new PedidoDAO();
            List<Pedido> lst = pedDAO.consultaGeral();
        %>

        <!-- Se não houver pedidos -->
        <%
            if (lst == null || lst.isEmpty()) {
        %>
                <div class="alert alert-warning text-center">
                    Nenhum pedido encontrado.
                </div>
        <%
            } else {
        %>

        <!-- Tabela responsiva -->
        <div class="table-responsive shadow-sm">
            <table class="table table-striped table-hover align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>ID Pedido</th>
                        <th>Vendedor</th>
                        <th>Cliente</th>
                        <th>Data</th>
                        <th>Pagamento</th>
                        <th>Total (R$)</th>
                        <th class="text-center">Descrição</th>
                        <th class="text-center">Pedido Completo</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Pedido ped : lst) { %>
                        <tr>
                            <td><%= ped.getIdPedido() %></td>
                            <td><%= ped.getNomeVendedor() %></td>
                            <td><%= ped.getNomeCliente() %></td>
                            <td><%= ped.getData() %></td>
                            <td><%= ped.getFormaPagamento() %></td>
                            <td><%= ped.getValorTotal() %></td>
                            <td><%= ped.getDescricao() %></td>
                            <td class="text-center">
                                <a href="cons_pedido_completo.jsp?id=<%= ped.getIdPedido() %>"
                                   class="btn btn-sm btn-info">
                                <i class="bi bi-card-list"></i> Dados
                                </a>
                            </td>
                        </tr>
                <a href="cons_pedido_completo.jsp"></a>
                    <% } %>
                </tbody>
            </table>
        </div>

        <% } %> <!-- fim do else -->

    </div>
    <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>
