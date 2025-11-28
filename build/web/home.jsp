<%-- 
    Document   : home
    Created on : 24 de nov. de 2025, 19:24:51
    Author     : Wagner Vianna
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <link href="assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <style>
        body {
            background: #f8f9fa;
        }

        .welcome-box {
            margin-top: 80px;
        }

        .welcome-icon {
            font-size: 60px;
            color: #0d6efd;
        }

        .card {
            border-radius: 12px;
        }
    </style>
</head>

<body class="d-flex justify-content-center">

    <div class="container d-flex justify-content-center">
        <div class="col-md-7 welcome-box">
            <div class="card shadow p-4 text-center">
                
                <div class="welcome-icon mb-3">
                    🚀
                </div>

                <h2 class="fw-bold mb-3">Bem-vindo ao Sistema de Pedidos</h2>

                <p class="text-muted fs-5">
                    Utilize o menu lateral para navegar pelo sistema.<br>
                    Aqui você pode gerenciar clientes, produtos, vendedores e pedidos.
                </p>

                <a href="cliente/consultarCliente/cliConsultaGeral.jsp" class="btn btn-primary mt-3">
                    Começar agora
                </a>
            </div>
        </div>
    </div>

</body>
</html>

