<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.exemple.model.User" %>
<%@ page import="com.mycompany.exemple.model.Message" %>
<%@ page import="java.util.Locale" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    Message missatge = (Message) request.getAttribute("missatgeLlegit");
    Locale localeActual = (Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma%>">
    <head>
        <title><fmt:message key="app.title" /> - <fmt:message key="view.title" /></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <style>
            .message-header {
                background-color: #a8ddec;
                color: #4a4a4a;
            }
            .message-body-container {
                border-left: 4px solid #a8ddec;
            }
        </style>
    </head>
    <body class="bg-light">

        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <div class="container py-4">
            <div class="card shadow-sm border-0 mb-4">
                <div class="card-header bg-secondary text-white py-3">
                    <h4 class="mb-0"><fmt:message key="view.title" /></h4>
                </div>
            </div>

            <% if (missatge != null) {
                    java.util.Date dataFormatejada = java.sql.Timestamp.valueOf(missatge.getData_sent());
            %>
            <style>
                .message-card {
                    border-radius: 24px;
                    background: white;
                    border: 1px solid #dadce0;
                }
                .subject-title {
                    font-size: 1.75rem;
                    color: #202124;
                    font-weight: 400;
                }
                .avatar-circle {
                    width: 40px;
                    height: 40px;
                    background: #e8f0fe;
                    color: #1a73e8;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: bold;
                }
            </style>

            <div class="container py-4">
                <div class="mb-3">
                    <a href="inbox.jsp" class="btn btn-light rounded-pill border-0"><i class="bi bi-arrow-left"></i></a>
                </div>

                <div class="message-card shadow-sm p-4 p-md-5">
                    <h1 class="subject-title mb-4"><%= missatge.getSubject()%></h1>

                    <div class="d-flex align-items-center mb-5">
                        <div class="avatar-circle me-3">
                            <%= missatge.getEmisor().getNomusuari().substring(0, 1).toUpperCase()%>
                        </div>
                        <div class="flex-grow-1">
                            <span class="fw-bold text-dark"><%= missatge.getEmisor().getNom()%></span> 
                            <span class="text-muted small">&lt;<%= missatge.getEmisor().getNomusuari()%>@calamot.mail&gt;</span>
                        </div>
                        <div class="text-muted small">
                            <fmt:formatDate value="<%= dataFormatejada%>" type="both" dateStyle="long" timeStyle="short" />
                        </div>
                    </div>

                    <div class="message-content text-dark" style="white-space: pre-wrap; line-height: 1.6; font-size: 1.05rem;">
                        <%= missatge.getContent()%>
                    </div>
                </div>
            </div>
            <% } else { %>
            <div class="alert alert-danger">Error: Missatge no trobat o no tens permisos.</div>
            <% }%>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>
    </body>
</html>
