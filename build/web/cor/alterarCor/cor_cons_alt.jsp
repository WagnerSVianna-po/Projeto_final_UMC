<%-- 
    Document   : consultar Cor para alterar
    Created on : 1 de nov. de 2025, 18:04:18
    Author     : Wagner Vianna
--%>

<%@page import="model.Cor"%>
<%@page import="model.DAO.CorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Atualizar</title>
    </head>
     <body class="bg-light">
         <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>


        <div class="container py-4">

            <h2 class="text-center mb-4">Atualizar Dados do Cor</h2>

            <%
                CorDAO corDAO = new CorDAO();
                Cor cor = new Cor();

                cor.setIdCor(Integer.parseInt(request.getParameter("idCor")));
                cor = corDAO.consultaId(cor);

                if (cor == null) {
            %>

                <div class="alert alert-danger text-center w-50 mx-auto">
                    Erro! Cor não encontrado.
                </div>

            <%
                } else {
            %>

            <!-- CARD CENTRALIZADO -->
            <div class="d-flex justify-content-center">
                <div class="card shadow p-4" style="width: 100%; max-width: 550px;">
                    
                    <form action="cor_alt.jsp" method="post">

                        <!-- ID Cor -->
                        <div class="mb-3">
                            <label class="form-label">ID Cor</label>
                            <input type="number" class="form-control" name="id"
                                   value="<%= cor.getIdCor() %>" readonly>
                        </div>

                        <!-- Nome -->
                        <div class="mb-3">
                            <label class="form-label">Nome</label>
                            <input type="text" class="form-control" name="nome"
                                   value="<%= cor.getNome() %>">
                        </div>

                        <!-- Botão de Salvar -->
                        <div class="d-grid">
                            <button type="submit" class="btn btn-success">
                                Salvar Alterações
                            </button>
                        </div>

                    </form>

                </div>
            </div>

            <%
                }
            %>

        </div>

        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
