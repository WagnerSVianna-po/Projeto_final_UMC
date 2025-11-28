<%-- 
    Document   : contPedido
    Created on : 7 de nov. de 2025, 20:06:08
    Author     : Wagner Vianna
--%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page import="java.util.List"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Finalização do Pedido</title>

    <!-- Bootstrap CSS -->
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">
    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="container mt-4 mb-4">

        <h2 class="text-center mb-4">Finalização do Pedido</h2>

        <%
            VendedorDAO venDAO = new VendedorDAO();
            List<Vendedor> vendedores = venDAO.consultaGeral();
        %>

        <!-- CARD DE FINALIZAÇÃO -->
        <div class="card shadow-sm">
            <div class="card-header fw-bold">
                Informações do Pedido
            </div>

            <div class="card-body">

                <form action="finalizarPedido.jsp" method="post" class="row g-3">

                    <!-- Vendedor -->
                    <div class="col-md-6">
                        <label class="form-label">Vendedor</label>
                        <select name="idVendedor" class="form-select" required>
                            <% for (Vendedor v : vendedores) { %>
                                <option value="<%= v.getIdVendedor() %>">
                                    <%= v.getNome() %>
                                </option>
                            <% } %>
                        </select>
                    </div>

                    <!-- Forma de Pagamento -->
                    <div class="col-md-6">
                        <label class="form-label">Forma de Pagamento</label>
                        <select name="fPag" class="form-select" required>
                            <option value="Crédito">Crédito</option>
                            <option value="Débito">Débito</option>
                            <option value="Pix">Pix</option>
                            <option value="Dinheiro">Dinheiro</option>
                            <option value="Boleto">Boleto</option>
                        </select>
                    </div>

                    <!-- Descrição -->
                    <div class="col-12">
                        <label class="form-label">Descrição</label>
                        <textarea name="descricao" class="form-control" rows="4" placeholder="Descrição do pedido (opcional)"></textarea>
                    </div>

                    <!-- Botão -->
                    <div class="col-12 mt-3">
                        <button class="btn btn-success w-100 py-2 fw-bold">
                            Finalizar Pedido
                        </button>
                    </div>

                </form>
            </div>
        </div>

    </div>

<script src="../../assets2/js/bootstrap.bundle.min.js"></script>
</body>
</html>

