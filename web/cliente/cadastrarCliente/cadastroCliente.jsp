<%-- 
    Document   : cadastroCliente
    Created on : 17 de out. de 2025, 19:57:10
    Author     : Rodrigo Issamu
--%>

<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro</title>
    </head>
    <body>
        <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>
        <h2>Cliente Cadastrado!</h2>
        
        <% 
        
            Cliente cli = new Cliente();
            ClienteDAO cliDAO = new ClienteDAO();
            
            cli.setNome(request.getParameter("nome"));
            cli.setEmpresa(request.getParameter("empresa"));
            cli.setFantasia(request.getParameter("fantasia"));
            cli.setCnpj(request.getParameter("cnpj"));
            cli.setTelefone(request.getParameter("telefone"));
            cli.setEndereco(request.getParameter("endereco"));
            cli.setBairro(request.getParameter("bairro"));
            cli.setCidade(request.getParameter("cidade"));
            cli.setEstado(request.getParameter("estado"));
        %>    
        <div class="card shadow mx-auto" style="max-width: 700px;">
                <div class="card-body">

                    <h5 class="card-title text-center mb-3">Dados Completos</h5>

                    <!-- TABELA COM OS DADOS -->
                    <table class="table table-bordered table-striped">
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
                        if (cliDAO.cadastrar(cli)) {
                    %>
                        <div class="alert alert-success text-center">
                            ✔ Cliente cadastrado com sucesso
                        </div>
                    <%
                        }else {
                    %>
                        <div class="alert alert-danger text-center">
                            ❌ Erro! Cliente não foi cadastrado
                        </div>
                    <%
                        }
                    %> 
                </div>
            </div>
                
        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
