<%-- 
    Document   : Consulta Geral
    Created on : 17 de out. de 2025, 12:51:06
    Author     : Rodrigo Issamu
--%>

<%@page import="model.DAO.CorDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Cor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="../../assets2/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link href="../../assets2/icons/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
        <title>Consulta</title>
    </head>
    <body class="bg-light p-4">
        <%
            if (session.getAttribute("autorizado") == null ||
                !session.getAttribute("autorizado").equals("sim")) {

                response.sendRedirect("../../index.html");
                return;
            }
        %>
        <div class="container">
            <h2>Lista de Cors</h2>
            <% 
                CorDAO corDAO = new CorDAO();
                List<Cor> lst = new ArrayList();
                lst = corDAO.consultaGeral();
            %>
            <div class="table-responsive shadow-sm">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID Cor</th>
                            <th>Nome</th>
                            <th class="text-center">Ações</th>
                        </tr>
                    </thead>

                <%
                    for (Cor cor : lst) {
                %>
                    <tr>
                        <td><%= cor.getIdCor() %></td>
                        <td><%= cor.getNome() %></td>
                        <td class="text-center">
                            <a href="../alterarCor/cor_cons_alt.jsp?idCor=<%= cor.getIdCor() %>"
                                class="btn btn-sm btn-warning">
                                <i class="bi bi-pencil-square"></i> Editar
                            </a>
                            <a href="../excluirCor/deletar.jsp?idCor=<%= cor.getIdCor() %>"
                                class="btn btn-sm btn-danger">
                                <i class="bi bi-trash "></i> Excluir
                            </a> 
                        </td>
                    </tr>
                <%
                    }
                %>
                </table>
            </div>
        </div>
        <script src="../../assets2/js/bootstrap.bundle.min.js" type="text/javascript"></script>
    </body>
</html>
