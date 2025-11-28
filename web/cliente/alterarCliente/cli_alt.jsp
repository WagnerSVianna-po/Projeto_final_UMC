<%-- 
    Document   : Cliente alterado
    Created on : 1 de nov. de 2025, 18:34:51
    Author     : Rodrigo Yssamu
--%>

<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Atualizar</title>
    </head>
     <body class="bg-light">
        <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>


        <div class="container py-4">

            <h2 class="text-center mb-4">Alteração de Dados</h2>

            <%
                Cliente cli = new Cliente();
                ClienteDAO cliDAO = new ClienteDAO();

                cli.setIdCliente(Integer.parseInt(request.getParameter("id")));
                cli.setNome(request.getParameter("nome"));
                cli.setEmpresa(request.getParameter("empresa"));
                cli.setFantasia(request.getParameter("fantasia"));
                cli.setTelefone(request.getParameter("telefone"));
                cli.setCnpj(request.getParameter("cnpj"));
                cli.setEndereco(request.getParameter("endereco"));
                cli.setBairro(request.getParameter("bairro"));
                cli.setCidade(request.getParameter("cidade"));
                cli.setEstado(request.getParameter("estado"));

                boolean atualizado = cliDAO.alterar(cli);
            %>

            <!-- CARD -->
            <div class="card shadow mx-auto" style="max-width: 700px;">
                <div class="card-body">

                    <h5 class="card-title text-center mb-3">Dados Recebidos</h5>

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
                    </table>

                    <!-- MENSAGEM DE RESULTADO -->
                    <%
                        if (atualizado) {
                    %>
                        <div class="alert alert-success text-center">
                            ✔ Cliente atualizado com sucesso!
                        </div>
                    <%
                        } else {
                    %>
                        <div class="alert alert-danger text-center">
                            ❌ Erro! Cliente não foi atualizado.
                        </div>
                    <%
                        }
                    %>
                </div>
            </div>

        </div>

        <script src="../../assets2/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
