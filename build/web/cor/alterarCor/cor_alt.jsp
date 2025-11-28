<%-- 
    Document   : Cor alterado
    Created on : 1 de nov. de 2025, 18:34:51
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.CorDAO"%>
<%@page import="model.Cor"%>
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
                Cor cor = new Cor();
                CorDAO corDAO = new CorDAO();

                cor.setIdCor(Integer.parseInt(request.getParameter("id")));
                cor.setNome(request.getParameter("nome"));

                boolean atualizado = corDAO.alterar(cor);
            %>

            <!-- CARD -->
            <div class="card shadow mx-auto" style="max-width: 700px;">
                <div class="card-body">

                    <h5 class="card-title text-center mb-3">Dados Recebidos</h5>

                    <!-- TABELA COM OS DADOS -->
                    <table class="table table-bordered table-striped">
                        <tr><th>ID</th><td><%= cor.getIdCor() %></td></tr>
                        <tr><th>Nome</th><td><%= cor.getNome() %></td></tr>
                    </table>

                    <!-- MENSAGEM DE RESULTADO -->
                    <%
                        if (atualizado) {
                    %>
                        <div class="alert alert-success text-center">
                            ✔ Cor atualizado com sucesso!
                        </div>
                    <%
                        } else {
                    %>
                        <div class="alert alert-danger text-center">
                            ❌ Erro! Cor não foi atualizado.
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
