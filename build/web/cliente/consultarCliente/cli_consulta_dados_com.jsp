<%-- 
    Document   : Consulta dados completos
    Created on : 18 de nov. de 2025, 20:10:50
    Author     : Rodrigo Yssamu
--%>

<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>
        <% 
        
            Cliente cli = new Cliente();
            ClienteDAO cliDAO = new ClienteDAO();
            
            cli.setIdCliente(Integer.parseInt(request.getParameter("idCliente")));
            cli = cliDAO.consultaId(cli);
        
        %>
        
        <div class="card shadow mx-auto" style="max-width: 700px;">
                <div class="card-body">

                    <h5 class="card-title text-center mb-3">Dados Completos</h5>

                    <!-- TABELA COM OS DADOS -->
                    <table class="table table-bordered table-striped">
                        <tr><th>ID</th><td><%= cli.getIdCliente() %></td></tr>
                        <tr><th>Nome</th><td><%= cli.getNome() %></td></tr>
                        <tr><th>Empresa</th><td><%= cli.getEmpresa() %></td></tr>
                        <tr><th>Fantasia</th><td><%= cli.getFantasia() %></td></tr>
                        <tr><th>CNPJ</th><td><%= cli.getCnpj() %></td></tr>
                        <tr><th>Telefone</th><td><%= cli.getTelefone() %></td></tr>
                        <tr><th>Endereço</th><td><%= cli.getEndereco() %></td></tr>
                        <tr><th>Bairro</th><td><%= cli.getBairro() %></td></tr>
                        <tr><th>Cidade</th><td><%= cli.getCidade() %></td></tr>
                        <tr><th>Estado</th><td><%= cli.getEstado() %></td></tr>
                        <tr><th>Fazer Pedido</th><td><a href="../../pedido/cadastrarPedido/cadastroPedido.jsp?idCliente=<%= cli.getIdCliente() %>"><i class="bi bi-cart text-success "></i></a></td></tr>
                        <tr><th>Alterar Dados</th><td><a href="../alterarCliente/cli_cons_alt.jsp?idCliente=<%= cli.getIdCliente() %>"><i class="bi bi-pencil text-warning"></i></a></td></tr>
                    </table>

                    <!-- MENSAGEM DE RESULTADO -->
                    <%
                        if (cli == null) {
                    %>
                        <div class="alert alert-danger text-center">
                            ❌ Erro! Cliente não encontrado.
                        </div>
                    <%
                        } 
                    %>
                </div>
            </div>
                
        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
