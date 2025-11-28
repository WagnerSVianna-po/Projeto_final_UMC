<%-- 
    Document   : deletar
    Created on : 18 de nov. de 2025, 21:39:04
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.ProdutoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body class="bg-light d-flex justify-content-center align-items-center vh-100">
        <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>
        <div class="card shadow p-4 text-center" style="width: 450px;">
            <h4 class="mb-3">Excluir Produto</h4>
            <%
                int id = Integer.parseInt(request.getParameter("idProduto"));
                ProdutoDAO prodDAO = new ProdutoDAO();


                try {
                    if(prodDAO.excluir(id)){
            %>
                    <div class="alert alert-success">Produto excluído com sucesso!</div>
            <%
                    } else {
            %>
                    <div class="alert alert-danger">Erro ao excluir produto!</div>
            <%
                    }
                } catch (Exception e) {
            %>
                <div class="alert alert-danger">Falha no banco: <%= e.getMessage() %></div>
            <% 
                }
            %>    
            <a href="../consultarProd/prodConsultaGeral.jsp" 
               class="btn btn-primary mt-3">
               Voltar
            </a>
        </div>
            <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
