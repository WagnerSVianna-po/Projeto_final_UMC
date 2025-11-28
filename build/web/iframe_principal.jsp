<%-- 
    Document   : menu com iframe
    Created on : 14 de nov. de 2025, 18:59:31
    Author     : Wagner Vianna
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Sistema de Pedidos</title>
    <link href="assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>

    <style>
        body, html {
            height: 100%;
            margin: 0;
        }

        .frame-container {
            height: calc(100vh - 56px); /* desconta altura da navbar */
            display: flex;
            overflow: hidden;
        }

        iframe {
            border: none;
            height: 100%;
        }

        #menu_frame {
            width: 260px;            /* tamanho do menu */
            border-right: 1px solid #ccc;
        }

        #principal_frame {
            flex-grow: 1;            /* ocupa todo o resto */
        }
    </style>
</head>
<body>

    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("index.html");
            return;
        }
    %>

    <!-- NAVBAR -->
    <nav class="navbar navbar-dark bg-primary">
        
        <span class="navbar-brand mb-0 h1 ps-3">
            <img
            class="mb-4"
            src="img/logo.jpg"
            alt=""
            width="72"
            height="57"/>
            Sistema de pedidos Moretti
        </span>
    </nav>

    <!-- ÁREA DOS IFRAMES -->
    <div class="frame-container">
        <iframe src="menu.html" name="menu_frame" id="menu_frame"></iframe>
        <iframe src="home.jsp" name="principal_frame" id="principal_frame"></iframe>
    </div>

    <script src="assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>

