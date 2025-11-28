<%-- 
    Document   : deletar
    Created on : 18 de nov. de 2025, 21:39:04
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.CorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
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
            int id = Integer.parseInt(request.getParameter("idCor"));
            CorDAO corDAO = new CorDAO();
            
            
            try {
                if(corDAO.excluir(id)){
        %>
                <div class="alert alert-success">Cor excluído com sucesso!</div>
        <%
                } else {
        %>
                <div class="alert alert-danger">Erro ao excluir Cor!</div>
        <%
                }
            } catch (Exception e) {
                out.println("Falha no banco: " + e.getMessage());
            }
        %>

    </body>
</html>
