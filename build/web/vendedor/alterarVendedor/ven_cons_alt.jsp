<%-- 
    Document   : Alterar vendedor
    Created on : 3 de nov. de 2025, 20:50:10
    Author     : MathO
--%>
<%@page import="model.Vendedor"%>
<%@page import="model.DAO.VendedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Atualizar Vendedor</title>
    <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
</head>

<body class="bg-light">
    <%
        if (session.getAttribute("autorizado") == null ||
            !session.getAttribute("autorizado").equals("sim")) {

            response.sendRedirect("../../index.html");
            return;
        }
    %>

    <div class="container py-5 d-flex justify-content-center">

        <div class="card shadow-sm" style="max-width: 600px; width: 100%;">
            <div class="card-body">

                <h3 class="text-center mb-4">
                    <i class="bi bi-pencil-square"></i> Atualizar Vendedor
                </h3>

                <%
                    VendedorDAO venDAO = new VendedorDAO();
                    Vendedor ven = new Vendedor();

                    ven.setIdVendedor(Integer.parseInt(request.getParameter("idVendedor")));
                    ven = venDAO.consultaId(ven);

                    if (ven == null) {
                %>

                    <div class="alert alert-danger text-center">
                        <i class="bi bi-exclamation-triangle-fill"></i> Erro! Vendedor não encontrado.
                    </div>

                    <div class="text-center mt-3">
                        <a href="../consultarVendedor/venConsultaGeral.jsp" class="btn btn-secondary">
                            <i class="bi bi-arrow-left"></i> Voltar
                        </a>
                    </div>

                <%
                    } else {
                %>

                <form action="ven_alt.jsp" method="post">

                    <div class="mb-3">
                        <label class="form-label">ID Vendedor</label>
                        <input type="number" name="id" value="<%= ven.getIdVendedor() %>" class="form-control" readonly>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Nome</label>
                        <input type="text" name="nome" value="<%= ven.getNome() %>" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" value="<%= ven.getEmail() %>" class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Telefone</label>
                        <input type="text" name="telefone" value="<%= ven.getTelefone() %>" class="form-control" required>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check-circle"></i> Salvar Alterações
                        </button>
                    </div>

                </form>

                <div class="text-center mt-3">
                    <a href="../consultarVendedor/venConsultaGeral.jsp" class="btn btn-secondary">
                        <i class="bi bi-arrow-left"></i> Voltar
                    </a>
                </div>

                <%
                    }
                %>

            </div>
        </div>

    </div>

</body>
</html>
