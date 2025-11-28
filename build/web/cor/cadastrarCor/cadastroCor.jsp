<%-- 
    Document   : cadastroCor
    Created on : 17 de out. de 2025, 19:57:10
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
        <h2>Cor Cadastrado!</h2>
        
        <% 
        
            Cor cor = new Cor();
            CorDAO corDAO = new CorDAO();
            
            cor.setNome(request.getParameter("nome"));
        %>    
        <div class="card shadow mx-auto" style="max-width: 700px;">
                <div class="card-body">

                    <h5 class="card-title text-center mb-3">Dados Completos</h5>

                    <!-- TABELA COM OS DADOS -->
                    <table class="table table-bordered table-striped">
                        <tr><th>Nome</th><td><%= cor.getNome() %></td></tr>
                    </table>

                    <!-- MENSAGEM DE RESULTADO -->
                    <%
                        if (corDAO.cadastrar(cor)) {
                    %>
                        <div class="alert alert-success text-center">
                            ✔ Cor cadastrado com sucesso
                        </div>
                    <%
                        }else {
                    %>
                        <div class="alert alert-danger text-center">
                            ❌ Erro! Cor não foi cadastrado
                        </div>
                    <%
                        }
                    %> 
                </div>
            </div>
                
        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
