<%-- 
    Document   : cons_pedido_completo
    Created on : 19 de nov. de 2025, 19:31:30
    Author     : Wagner Vianna
--%>

<%@page import="model.ItensPedido"%>
<%@page import="model.DAO.ItensPedidoDAO"%>
<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.Pedido"%>
<%@page import="model.DAO.PedidoDAO"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Pedido Completo</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>

    <style>
        body {
            background-color: #f8f9fa;
            padding: 20px;
        }
        .pedido-box {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            border: 1px solid #ddd;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        .titulo-secao {
            font-weight: bold;
            border-bottom: 2px solid #000;
            padding-bottom: 4px;
            margin-bottom: 10px;
            font-size: 18px;
        }
    </style>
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
        Pedido ped = new Pedido();
        PedidoDAO pedDAO = new PedidoDAO();
        ItensPedidoDAO itemDAO = new ItensPedidoDAO();

        ped.setIdPedido(Integer.parseInt(request.getParameter("id")));
        int idPedido = Integer.parseInt(request.getParameter("id"));

        ped = pedDAO.consultaCompleta(ped);
        List<ItensPedido> itens = itemDAO.listarPorPedido(idPedido);
    %>

    <div class="container pedido-box">

        <!-- Título -->
        <h3 class="text-center mb-4">Pedido de Venda Nº <%= ped.getIdPedido() %></h3>

        <!-- Dados do Pedido -->
        <div class="titulo-secao">Dados do Pedido</div>
        <div class="row mb-3">
            <div class="col-sm-4"><strong>Emissão:</strong> <%= ped.getData() %></div>
            <div class="col-sm-4"><strong>Pagamento:</strong> <%= ped.getFormaPagamento() %></div>
            <div class="col-sm-6"><strong>Vendedor:</strong> <%= ped.getNomeVendedor() %></div>
        </div>

        <!-- Dados do Cliente -->
        <div class="titulo-secao">Cliente</div>
        <div class="row mb-3">
            <div class="col-sm-2"><strong>Cliente:</strong> <%= ped.getCliente().getEmpresa() %></div>
            <div class="col-sm-2"><strong>Fantasia:</strong> <%= ped.getCliente().getFantasia() %></div>

            <div class="col-sm-8"><strong>CNPJ:</strong> <%= ped.getCliente().getCnpj() %></div>    

            <div class="col-sm-2"><strong>Endereço:</strong> <%= ped.getCliente().getEndereco() %></div>
            <div class="col-sm-2"><strong>Bairro:</strong> <%= ped.getCliente().getBairro() %></div>

            <div class="col-sm-2"><strong>Cidade:</strong> <%= ped.getCliente().getCidade() %></div>
            <div class="col-sm-2"><strong>Estado:</strong> <%= ped.getCliente().getEstado() %></div>
        </div>

        <!-- Itens -->
        <div class="titulo-secao">Itens do Pedido</div>

        <div class="table-responsive">
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Código</th>
                        <th>Produto</th>
                        <th>Tamanho</th>
                        <th>Cor</th>
                        <th>Quantidade</th>
                        <th>V. Unitário</th>
                        <th>V. Total</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (ItensPedido it : itens) { %>
                        <tr>
                            <td><%= it.getProduto().getIdProduto() %></td>
                            <td><%= it.getProduto().getNome() %></td>
                            <td><%= it.getProduto().getTamanho() %></td>
                            <td><%= it.getCor().getNome() %></td>
                            <td><%= it.getQuantidade() %></td>
                            <td>R$ <%= it.getProduto().getPreco() %></td>
                            <td>R$ <%= it.getSubtotal() %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <!-- Totais -->
        <div class="titulo-secao">Totais</div>
        <p><strong>Total de Itens:</strong> <%= itens.size() %></p>
        <p><strong>Valor Total:</strong> R$ <%= ped.getValorTotal() %></p>

        <!-- Rodapé / Assinatura -->
        <div class="mt-4 pt-3 border-top">
            <p><strong>Recebemos os produtos em perfeitas condições.</strong></p>

            <p>Nome Legível: ________________________________________________</p>
            <p>Data: ____/____/________</p>
        </div>

    </div>

<script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
</body>
</html>

