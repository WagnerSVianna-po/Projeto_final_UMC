<%-- 
    Document   : FinalizarPedido
    Created on : 27 de out. de 2025, 21:09:05
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.VendedorDAO"%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page import="model.ItensPedido"%>
<%@page import="java.util.List"%>
<%@page import="model.DAO.ItensPedidoDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pedido Finalizado</title>

    <!-- Bootstrap -->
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

        <h2 class="text-center mb-4">Pedido Finalizado</h2>

        <%
            Cliente cli = new Cliente();
            ClienteDAO cliDAO = new ClienteDAO();
            Vendedor ven = new Vendedor();
            VendedorDAO venDAO = new VendedorDAO();
            Pedido pe = new Pedido();
            PedidoDAO peDAO = new PedidoDAO();

            HttpSession sessao = request.getSession();
            Integer idClienteSessao = (Integer) sessao.getAttribute("idCliente");
            Integer idPedidoSessao = (Integer) sessao.getAttribute("idPedido");

            if (idClienteSessao == null || idPedidoSessao == null) {
                out.println("<div class='alert alert-danger'>Erro: Sessão expirada ou dados ausentes.</div>");
                return;
            }

            int idCliente = idClienteSessao;
            int idPedido = idPedidoSessao;

            // Salvar forma de pagamento e descrição
            pe.setIdVendedor(Integer.parseInt(request.getParameter("idVendedor")));
            pe.setFormaPagamento(request.getParameter("fPag"));
            pe.setDescricao(request.getParameter("descricao"));
            pe.setIdPedido(idPedido);

            peDAO.atualizaFinal(pe);

            ItensPedidoDAO itDAO = new ItensPedidoDAO();
            List<ItensPedido> itens = itDAO.listarPorPedido(idPedido);

            cli.setIdCliente(idCliente);
            cli = cliDAO.consultaId(cli);

            ven.setIdVendedor(Integer.parseInt(request.getParameter("idVendedor")));
            ven = venDAO.consultaId(ven);
        %>

        <!-- ALERTA DE SUCESSO -->
        <div class="alert alert-success text-center fw-bold">
            ✔ Pedido finalizado com sucesso!
        </div>

        <!-- CARD CLIENTE -->
        <div class="card mb-4 shadow-sm">
            <div class="card-header fw-bold">Dados do Cliente</div>
            <div class="card-body">
                <p><b>Nome:</b> <%= cli.getNome() %></p>
                <p><b>Empresa:</b> <%= cli.getEmpresa() %></p>
                <p><b>Fantasia:</b> <%= cli.getFantasia() %></p>
            </div>
        </div>

        <!-- CARD PEDIDO -->
        <div class="card mb-4 shadow-sm">
            <div class="card-header fw-bold">Informações do Pedido</div>
            <div class="card-body">
                <p><b>Vendedor:</b> <%= ven.getNome() %></p>
                <p><b>Forma de Pagamento:</b> <%= pe.getFormaPagamento() %></p>
                <p><b>Descrição:</b> <%= pe.getDescricao() %></p>
            </div>
        </div>

        <!-- TABELA DE ITENS -->
        <div class="card shadow-sm">
            <div class="card-header fw-bold">Itens do Pedido</div>
            <div class="card-body table-responsive">
                <table class="table table-striped table-bordered">
                    <thead class="table-dark">
                        <tr>
                            <th>Produto</th>
                            <th>Cor</th>
                            <th>Quantidade</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (ItensPedido i : itens) { %>
                            <tr>
                                <td><%= i.getProduto().getNome() %></td>
                                <td><%= i.getCor().getNome() %></td>
                                <td><%= i.getQuantidade() %></td>
                                <td>R$ <%= String.format("%.2f", i.getSubtotal()) %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- BOTÃO VOLTAR AO MENU -->
        <div class="mt-4">
            <a href="../consultaPedido/cons_pedido_completo.jsp?id=<%= idPedido %>" class="btn btn-primary w-100 py-2 fw-bold">Pedido Completo</a>
        </div>

        <%
            // Limpar a sessão após finalizar
            sessao.removeAttribute("idPedido");
            sessao.removeAttribute("idCliente");
        %>

    </div>

<script src="../../assets2/js/bootstrap.bundle.min.js"></script>
</body>
</html>

