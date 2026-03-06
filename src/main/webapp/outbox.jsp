<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.exemple.model.User" %>
<%@ page import="com.mycompany.exemple.model.Message" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Locale" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    // Recuperamos la lista inyectada por el OutboxServlet
    List<Message> missatgesEnviats = (List<Message>) request.getAttribute("missatgesEnviats");
    Locale localeActual = (Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma %>">
<head>
    <title><fmt:message key="app.title" /> - <fmt:message key="outbox.title" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        /* Ajuste de color para la "cápsula" del destinatario */
        .badge-receiver { background-color: #b3e5fc; color: #02567a; }
    </style>
</head>
<body class="bg-light">

    <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

    <div class="container py-4">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-secondary text-white py-3">
                <h4 class="mb-0"><i class="bi bi-send-check-fill"></i> <fmt:message key="outbox.title" /></h4>
            </div>
            
            <div class="card-body p-0">
                <% if (missatgesEnviats == null || missatgesEnviats.isEmpty()) { %>
                    <div class="p-5 text-center bg-light rounded-bottom">
                        <p class="mt-3 text-muted fw-bold"><fmt:message key="outbox.empty" /></p>
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light border-bottom border-info border-2">
                                <tr>
                                    <th class="px-4 py-3"><fmt:message key="outbox.receiver" /></th>
                                    <th class="py-3"><fmt:message key="outbox.subject" /></th>
                                    <th class="text-end px-4 py-3"><fmt:message key="outbox.date" /></th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                    for(Message m : missatgesEnviats) { 
                                        // Convertimos la fecha con TU getter
                                        java.util.Date dataFormatejada = java.sql.Timestamp.valueOf(m.getData_sent());
                                %>
                                <tr>
                                    <td class="px-4">
                                        <span class="badge badge-receiver rounded-pill px-3 py-2 fw-normal">
                                            <%= m.getReceptor().getNomusuari() %>
                                        </span>
                                    </td>
                                    <td><%= m.getSubject() %></td>
                                    <td class="text-end px-4">
                                        <fmt:formatDate value="<%= dataFormatejada %>" type="both" dateStyle="medium" timeStyle="medium" />
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>
