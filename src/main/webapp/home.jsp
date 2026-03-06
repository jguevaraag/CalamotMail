<%@page import="com.mycompany.exemple.model.User"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.util.Locale" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    User usuari = (User) session.getAttribute("userLogat");
    Date darrerAcces = (Date) session.getAttribute("lastLoginDate");
    Locale localeActual = (Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma %>">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><fmt:message key="app.title" /> - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <style>
        body { background-color: #f6f8fc; font-family: 'Roboto', sans-serif; }
        .welcome-section { color: #202124; padding: 2rem 0; }
        .app-card {
            border: 1px solid #e0e0e0;
            border-radius: 24px;
            transition: all 0.3s ease;
            background: white;
            text-decoration: none !important;
        }
        .app-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            transform: translateY(-5px);
            border-color: #1a73e8;
        }
        .icon-box {
            font-size: 2.5rem;
            width: 70px;
            height: 70px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 16px;
            margin: 0 auto 1.5rem;
        }
        .admin-section {
            background-color: #fff8e1;
            border-radius: 28px;
            padding: 2rem;
            border: 1px solid #ffe082;
        }
    </style>
</head>
<body>
    <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

    <div class="container py-4">
        <div class="welcome-section text-center mb-5">
            <h1 class="display-5 fw-normal">
                <fmt:message key="home.welcome"><fmt:param value="<%= usuari.getNom() %>" /></fmt:message>
            </h1>
            <p class="text-muted">
                <i class="bi bi-clock-history me-1"></i>
                <% if (darrerAcces != null) { %>
                    <fmt:message key="home.last_access" /> <fmt:formatDate value="<%= darrerAcces %>" type="both" dateStyle="medium" />
                <% } else { %>
                    <fmt:message key="home.first_time" />
                <% } %>
            </p>
        </div>

        <div class="row g-4 mb-5">
            <div class="col-md-4">
                <a href="SendServlet" class="card h-100 app-card p-4 text-center">
                    <div class="icon-box bg-primary text-white shadow-sm">
                        <i class="bi bi-pencil-square"></i>
                    </div>
                    <h5 class="fw-bold text-dark"><fmt:message key="home.btn.send" /></h5>
                    <p class="small text-muted mb-0"><fmt:message key="home.btn.send.desc" /></p>
                </a>
            </div>
            <div class="col-md-4">
                <a href="inbox.jsp" class="card h-100 app-card p-4 text-center">
                    <div class="icon-box" style="background-color: #e8f0fe; color: #1a73e8;">
                        <i class="bi bi-inbox"></i>
                    </div>
                    <h5 class="fw-bold text-dark"><fmt:message key="home.btn.inbox" /></h5>
                    <p class="small text-muted mb-0"><fmt:message key="home.btn.inbox.desc" /></p>
                </a>
            </div>
            <div class="col-md-4">
                <a href="OutboxServlet" class="card h-100 app-card p-4 text-center">
                    <div class="icon-box" style="background-color: #fef7e0; color: #f9ab00;">
                        <i class="bi bi-send"></i>
                    </div>
                    <h5 class="fw-bold text-dark"><fmt:message key="home.btn.outbox" /></h5>
                    <p class="small text-muted mb-0"><fmt:message key="home.btn.outbox.desc" /></p>
                </a>
            </div>
        </div>

        <% if (usuari.isType()) { %>
            <div class="admin-section shadow-sm mb-5">
                <h5 class="text-dark mb-4 fw-bold"><i class="bi bi-shield-check text-warning me-2"></i>Consola d'Administració</h5>
                <div class="row g-3">
                    <div class="col-md-6">
                        <a href="ManageUsersServlet" class="btn btn-white w-100 py-3 border rounded-4 text-start ps-4 shadow-sm bg-white">
                            <i class="bi bi-people-fill text-primary me-2"></i> <fmt:message key="home.btn.users" />
                        </a>
                    </div>
                    <div class="col-md-6">
                        <a href="RankingServlet" class="btn btn-white w-100 py-3 border rounded-4 text-start ps-4 shadow-sm bg-white">
                            <i class="bi bi-bar-chart-fill text-success me-2"></i> <fmt:message key="home.btn.ranking" />
                        </a>
                    </div>
                </div>
            </div>
        <% } %>
    </div>

    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
</body>
</html>