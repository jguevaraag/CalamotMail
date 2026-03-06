<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.exemple.model.RankingRecord" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    List<RankingRecord> ranking = (List<RankingRecord>) request.getAttribute("ranking");
    java.util.Locale localeActual = (java.util.Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma %>">
<head>
    <title><fmt:message key="app.title" /> - <fmt:message key="admin.ranking.title" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</head>
<body class="bg-light">

    <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

    <div class="container py-4">
        <div class="card shadow-sm border-0 border-warning border-top border-4">
            <div class="card-header bg-white py-3 d-flex align-items-center">
                <i class="bi bi-trophy-fill text-warning fs-3 me-3"></i>
                <h4 class="mb-0 fw-bold text-dark"><fmt:message key="admin.ranking.title" /></h4>
            </div>
            
            <div class="card-body p-0">
                <% if (ranking == null || ranking.isEmpty()) { %>
                    <div class="p-5 text-center text-muted">
                        <p class="mb-0"><fmt:message key="admin.ranking.empty" /></p>
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0 text-center">
                            <thead class="table-light">
                                <tr>
                                    <th class="py-3">#</th>
                                    <th><fmt:message key="admin.ranking.username" /></th>
                                    <th><fmt:message key="admin.ranking.name" /></th>
                                    <th><fmt:message key="admin.ranking.total" /></th>
                                </tr>
                            </thead>
                            <tbody>
                                <% 
                                    int pos = 1;
                                    for(RankingRecord r : ranking) { 
                                        // Colores para el Top 3
                                        String colorClass = "";
                                        String icon = "";
                                        if (pos == 1) { colorClass = "text-warning fw-bold fs-5"; icon = "<i class='bi bi-award-fill'></i>"; }
                                        else if (pos == 2) { colorClass = "text-secondary fw-bold fs-5"; icon = "<i class='bi bi-award-fill'></i>"; }
                                        else if (pos == 3) { colorClass = "text-danger fw-bold fs-5"; icon = "<i class='bi bi-award-fill' style='color: #cd7f32;'></i>"; }
                                %>
                                <tr>
                                    <td class="<%= colorClass %>"><%= icon %> <%= pos %></td>
                                    <td class="fw-bold text-primary">@<%= r.getNomUsuari() %></td>
                                    <td><%= r.getNom() %></td>
                                    <td>
                                        <span class="badge bg-success rounded-pill px-3 py-2 fs-6">
                                            <%= r.getTotal() %>
                                        </span>
                                    </td>
                                </tr>
                                <% 
                                        pos++;
                                    } 
                                %>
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
