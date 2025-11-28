<%-- 
    Document   : Consulta Geral
    Created on : 17 de out. de 2025, 12:51:06
    Author     : Rodrigo Issamu
--%>

<%@page import="model.DAO.ClienteDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
        <title>Consulta</title>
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
            <h2>Lista de Clientes</h2>
            <% 
                ClienteDAO cDAO = new ClienteDAO();
                List<Cliente> lst = new ArrayList();
                lst = cDAO.consultaGeral();
            %>
            <div class="table-responsive shadow-sm">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID Cliente</th>
                            <th>Nome</th>
                            <th>Empresa</th>
                            <th>Fantasia</th>
                            <th class="text-center">Ações</th>
                        </tr>
                    </thead>

                <%
                    for (Cliente cli : lst) {
                %>
                    <tr>
                        <td><%= cli.getIdCliente() %></td>
                        <td><%= cli.getNome() %></td>
                        <td><%= cli.getEmpresa() %></td>
                        <td><%= cli.getFantasia() %></td>
                        <td class="text-center">
                            <a  href="../../pedido/cadastrarPedido/cadastroPedido.jsp?idCliente=<%= cli.getIdCliente() %>"
                                class="btn btn-sm btn-success"> 
                                <i class="bi bi-cart "></i> Pedido
                            </a>
                            <a href="../alterarCliente/cli_cons_alt.jsp?idCliente=<%= cli.getIdCliente() %>"
                                class="btn btn-sm btn-warning">
                                <i class="bi bi-pencil-square"></i> Editar
                            </a>
                            <a href="../excluirCliente/deletar.jsp?idCliente=<%= cli.getIdCliente() %>"
                                class="btn btn-sm btn-danger">
                                <i class="bi bi-trash "></i> Excluir
                            </a> 
                            <a href="cli_consulta_dados_com.jsp?idCliente=<%= cli.getIdCliente() %>"
                               class="btn btn-sm btn-info">
                                <i class="bi bi-card-list"></i> Dados
                            </a>    
                        </td>
                    </tr>
                <%
                    }
                %>
                </table>
            </div>
        </div>
        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
