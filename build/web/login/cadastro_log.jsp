<%-- 
    Document   : cadastrologin
    Created on : 13 de nov. de 2025, 19:57:10
    Author     : Matheus Barbosa
--%>

<%@page import="model.DAO.loginDAO"%>
<%@page import="model.login"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cadastro</title>
    </head>
    <body>
        
        <% 
        
            login log = new login();
            loginDAO logDAO = new loginDAO();
            
            log.setNome(request.getParameter("nome"));
            log.setEmail(request.getParameter("email"));
            log.setSenha(request.getParameter("senha"));

            if(logDAO.cadastrar(log)) {
                out.println("<br><br>Usuario cadastrado com sucesso!!");%>
                <script> window.location.href="../index.html"; </script>
            <%} else {
                out.println("<br><br>ERRO! Usuario não cadastrado");
            }
            
           
            
        %>
    </body>
</html>
