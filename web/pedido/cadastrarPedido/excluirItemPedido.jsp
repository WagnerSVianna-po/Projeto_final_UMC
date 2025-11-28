<%-- 
    Document   : excluirItemPedido
    Created on : 24 de nov. de 2025, 20:05:51
    Author     : Xxwag
--%>

<%@page import="model.DAO.PedidoDAO"%>
<%@page import="model.DAO.ItensPedidoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Remover Item</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
</head>

<body class="bg-light">

<%
    // 🔒 Verificar login
    if (session.getAttribute("autorizado") == null ||
        !session.getAttribute("autorizado").equals("sim")) {

        response.sendRedirect("../../index.html");
        return;
    }

    // 📌 Receber ID do item
    int idItem = Integer.parseInt(request.getParameter("idItem"));

    // DAO
    ItensPedidoDAO itemDAO = new ItensPedidoDAO();
    PedidoDAO pedidoDAO = new PedidoDAO();

    // Recuperar ID do pedido na sessão
    Integer idPedido = (Integer) session.getAttribute("idPedido");

    boolean sucesso = false;
    try {
        sucesso = itemDAO.excluir(idItem);

        // Após excluir, atualizar TOTAL do pedido
        if (idPedido != null) {
            pedidoDAO.atualizarTotal(idPedido);
        }

    } catch (Exception e) {
        out.println("<div class='alert alert-danger text-center mt-5'>Erro: " + e.getMessage() + "</div>");
    }
%>

<div class="container d-flex justify-content-center mt-5">

    <div class="card shadow p-4" style="max-width: 450px; width: 100%;">

        <% if (sucesso) { %>
            <div class="alert alert-success text-center">
                Item removido com sucesso!
            </div>
        <% } else { %>
            <div class="alert alert-danger text-center">
                Erro ao remover o item.
            </div>
        <% } %>

        <a href="cadastroPedido.jsp" class="btn btn-primary w-100 mt-3">
            Voltar ao Pedido
        </a>

    </div>
</div>

<script src="../../assets2/js/bootstrap.bundle.min.js"></script>
</body>
</html>

