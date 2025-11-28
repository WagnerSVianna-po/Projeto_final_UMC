<%-- 
    Document   : cadastroPedido
    Created on : 20 de out. de 2025, 18:40:41
    Author     : Wagner Vianna
--%>

<%@page import="model.DAO.ItensPedidoDAO"%>
<%@page import="model.ItensPedido"%>
<%@page import="model.Cor"%>
<%@page import="java.util.List"%>
<%@page import="model.Produto"%>
<%@page import="model.DAO.CorDAO"%>
<%@page import="model.DAO.ProdutoDAO"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="java.time.LocalDate"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.ClienteDAO"%>
<%@page import="model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cadastrar Pedido</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>

    <style>
        .titulo-cliente {
            font-size: 1.3rem;
            font-weight: bold;
        }
        .titulo-sub {
            font-size: 1rem;
            color: #555;
        }
    </style>
</head>

<body class="bg-light">
    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="container mt-4">

        <h2 class="text-center mb-4">Cadastro de Pedido</h2>

        <%
            Cliente cli = new Cliente();
            ClienteDAO cliDAO = new ClienteDAO();
            ProdutoDAO prodDAO = new ProdutoDAO();
            CorDAO corDAO = new CorDAO();

            List<Produto> produtos = prodDAO.consultaGeral();
            List<Cor> cores = corDAO.consultaGeral();

            HttpSession sessao = request.getSession();
            Integer idPedidoSessao = (Integer) sessao.getAttribute("idPedido");

            Integer idClienteSessao = (Integer) sessao.getAttribute("idCliente");

            // Buscar cliente
            if (idClienteSessao != null) {
                cli.setIdCliente(idClienteSessao);
                cli = cliDAO.consultaId(cli);
            } else if (request.getParameter("idCliente") != null) {
                cli.setIdCliente(Integer.parseInt(request.getParameter("idCliente")));
                cli = cliDAO.consultaId(cli);
                sessao.setAttribute("idCliente", cli.getIdCliente());
            } else {
                out.println("<div class='alert alert-danger'>Cliente não localizado</div>");
            }

            // Criar pedido caso ainda não exista
            if (idPedidoSessao == null) {
                Pedido novoPedido = new Pedido();
                novoPedido.setIdCliente(cli.getIdCliente());
                novoPedido.setData(LocalDate.now().toString());

                PedidoDAO pedidoDAO = new PedidoDAO();
                int idGerado = pedidoDAO.cadastrar(novoPedido);

                sessao.setAttribute("idPedido", idGerado);
                idPedidoSessao = idGerado;
            }

            // Salvar item
            String acao = request.getParameter("acao");
            if ("adicionar".equals(acao)) {
                int idPedido = Integer.parseInt(request.getParameter("idPedido"));
                int idProduto = Integer.parseInt(request.getParameter("idProduto"));
                int quantidade = Integer.parseInt(request.getParameter("quantidade"));
                int idCor = Integer.parseInt(request.getParameter("idCor"));

                Produto p = prodDAO.buscarId2(idProduto);
                double subtotal = p.getPreco() * quantidade;

                ItensPedido item = new ItensPedido();
                item.setId_pedido(idPedido);

                // Produto
                Produto pd = new Produto();
                pd.setIdProduto(idProduto);
                item.setProduto(pd);

                // Cor
                Cor cr = new Cor();
                cr.setIdCor(idCor);
                item.setCor(cr);

                item.setQuantidade(quantidade);
                item.setSubtotal(subtotal);

                ItensPedidoDAO itemDAO = new ItensPedidoDAO();
                itemDAO.cadastrar(item);

                PedidoDAO pediDAO = new PedidoDAO();
                pediDAO.atualizarTotal(idPedido);
            }
        %>

        <!-- CARD DADOS DO CLIENTE -->
        <div class="card mb-4">
            <div class="card-body">
                <div class="titulo-cliente"><%= cli.getNome() %></div>
                <div class="titulo-sub"><%= cli.getEmpresa() %></div>
                <div class="titulo-sub"><%= cli.getFantasia() %></div>
            </div>
        </div>

        <!-- CARD FORM DE ADIÇÃO DE ITEM -->
        <div class="card mb-4">
            <div class="card-header fw-bold">
                Adicionar Item ao Pedido
            </div>

            <div class="card-body">

                <form action="cadastroPedido.jsp" method="post" class="row g-3">

                    <input type="hidden" name="acao" value="adicionar">
                    <input type="hidden" name="idPedido" value="<%= idPedidoSessao %>">

                    <div class="col-md-5">
                        <label class="form-label">Produto</label>
                        <select name="idProduto" class="form-select">
                            <% for (Produto p : produtos) { %>
                                <option value="<%= p.getIdProduto() %>">
                                    <%= p.getNome() %> - <%= p.getTamanho() %>
                                </option>
                            <% } %>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <label class="form-label">Cor</label>
                        <select name="idCor" class="form-select">
                            <% for (Cor c : cores) { %>
                                <option value="<%= c.getIdCor() %>"><%= c.getNome() %></option>
                            <% } %>
                        </select>
                    </div>

                    <div class="col-md-2">
                        <label class="form-label">Quantidade</label>
                        <input type="number" name="quantidade" class="form-control">
                    </div>

                    <div class="col-md-2 d-flex align-items-end">
                        <button class="btn btn-primary w-100">
                            Adicionar
                        </button>
                    </div>

                </form>

            </div>
        </div>

        <!-- LISTA DE ITENS -->
        <%
            ItensPedidoDAO itDAO = new ItensPedidoDAO();
            List<ItensPedido> itens = itDAO.listarPorPedido(idPedidoSessao);
        %>

        <div class="card mb-4">
            <div class="card-header fw-bold">Itens do Pedido</div>

            <div class="card-body table-responsive">

                <% if (itens != null && !itens.isEmpty()) { %>

                    <table class="table table-striped table-bordered">
                        <thead class="table-dark">
                            <tr>
                                <th>Produto</th>
                                <th>Cor</th>
                                <th>Quantidade</th>
                                <th>Subtotal</th>
                                <th>Ações</th>
                            </tr>
                        </thead>

                        <tbody>
                            <% for (ItensPedido i : itens) { %>
                                <tr>
                                    <td><%= i.getProduto().getNome() %></td>
                                    <td><%= i.getCor().getNome() %></td>
                                    <td><%= i.getQuantidade() %></td>
                                    <td>R$ <%= i.getSubtotal() %></td>
                                    <td class="text-center">
                                        <a href="excluirItemPedido.jsp?idItem=<%= i.getId_item() %>"
                                            class="btn btn-sm btn-danger">
                                            <i class="bi bi-trash "></i> Excluir
                                        </a> 
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>

                <% } else { %>

                    <div class="alert alert-secondary text-center">
                        Nenhum item adicionado ainda.
                    </div>

                <% } %>

            </div>
        </div>

        <!-- BOTÃO DE CONTINUAR -->
        <form action="contPedido.jsp" method="post">
            <button class="btn btn-success w-100 py-2 fw-bold">
                Continuar Pedido
            </button>
        </form>

    </div>

<script src="../../assets2/js/bootstrap.bundle.min.js"></script>
</body>
</html>


