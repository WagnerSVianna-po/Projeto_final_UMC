<%-- 
    Document   : consultar cliente pelo nome
    Created on : 7 de nov. de 2025, 21:36:06
    Author     : Rodrigo Yssamu
--%>

<%@page import="model.Cliente"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <title>consulta</title>
    </head>
    <body>
        <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>

        <div class="container d-flex justify-content-center align-items-center" style="height: 100vh;">
            <form action="cli_cons_alt_nome.jsp" method="post" class="p-4 border rounded shadow-lg bg-light">

                <h4 class="mb-3 text-center">Consultar Cliente</h4>

                <div class="mb-3">
                    <input type="text" name="nome" class="form-control" placeholder="Nome do cliente">
                </div>

                <button type="submit" class="btn btn-primary w-100">Consultar</button>

            </form>
        </div>

        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
