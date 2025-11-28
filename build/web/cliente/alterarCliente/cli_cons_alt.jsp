<%-- 
    Document   : consultar cliente para alterar
    Created on : 1 de nov. de 2025, 18:04:18
    Author     : Rodrigo Yssamu
--%>

<%@page import="model.Cliente"%>
<%@page import="model.DAO.ClienteDAO"%>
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

            <h2 class="text-center mb-4">Atualizar Dados do Cliente</h2>

            <%
                ClienteDAO cliDAO = new ClienteDAO();
                Cliente cli = new Cliente();

                cli.setIdCliente(Integer.parseInt(request.getParameter("idCliente")));
                cli = cliDAO.consultaId(cli);

                if (cli == null) {
            %>

                <div class="alert alert-danger text-center w-50 mx-auto">
                    Erro! Cliente não encontrado.
                </div>

            <%
                } else {
            %>

            <!-- CARD CENTRALIZADO -->
            <div class="d-flex justify-content-center">
                <div class="card shadow p-4" style="width: 100%; max-width: 550px;">
                    
                    <form action="cli_alt.jsp" method="post">

                        <!-- ID Cliente -->
                        <div class="mb-3">
                            <label class="form-label">ID Cliente</label>
                            <input type="number" class="form-control" name="id"
                                   value="<%= cli.getIdCliente() %>" readonly>
                        </div>

                        <!-- Nome -->
                        <div class="mb-3">
                            <label class="form-label">Nome</label>
                            <input type="text" class="form-control" name="nome"
                                   value="<%= cli.getNome() %>">
                        </div>

                        <!-- Empresa -->
                        <div class="mb-3">
                            <label class="form-label">Empresa</label>
                            <input type="text" class="form-control" name="empresa"
                                   value="<%= cli.getEmpresa() %>">
                        </div>

                        <!-- Fantasia -->
                        <div class="mb-3">
                            <label class="form-label">Nome Fantasia</label>
                            <input type="text" class="form-control" name="fantasia"
                                   value="<%= cli.getFantasia() %>">
                        </div>

                        <!-- CNPJ -->
                        <div class="mb-3">
                            <label class="form-label">CNPJ</label>
                            <input type="text" class="form-control" name="cnpj"
                                   value="<%= cli.getCnpj() %>">
                        </div>

                        <!-- Telefone -->
                        <div class="mb-3">
                            <label class="form-label">Telefone</label>
                            <input type="text" class="form-control" name="telefone"
                                   value="<%= cli.getTelefone() %>">
                        </div>

                        <hr class="my-4">

                        <h5 class="text-center mb-3">Endereço</h5>

                        <!-- Endereço -->
                        <div class="mb-3">
                            <label class="form-label">Endereço</label>
                            <input type="text" class="form-control" name="endereco"
                                   value="<%= cli.getEndereco() %>">
                        </div>

                        <!-- Bairro -->
                        <div class="mb-3">
                            <label class="form-label">Bairro</label>
                            <input type="text" class="form-control" name="bairro"
                                   value="<%= cli.getBairro() %>">
                        </div>

                        <!-- Cidade -->
                        <div class="mb-3">
                            <label class="form-label">Cidade</label>
                            <input type="text" class="form-control" name="cidade"
                                   value="<%= cli.getCidade() %>">
                        </div>

                        <!-- Estado -->
                        <div class="mb-3">
                            <label class="form-label">Estado</label>
                            <input type="text" class="form-control" name="estado"
                                   value="<%= cli.getEstado() %>">
                        </div>

                        <!-- Botão de Salvar -->
                        <div class="d-grid">
                            <button type="submit" class="btn btn-success">
                                Salvar Alterações
                            </button>
                        </div>

                    </form>

                </div>
            </div>

            <%
                }
            %>

        </div>

        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
