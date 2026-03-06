<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Locale" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    Locale localeActual = (Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma %>">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><fmt:message key="app.title" /> - <fmt:message key="nav.login" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <style>
        body {
            background-color: #f6f8fc;
            font-family: 'Roboto', sans-serif;
        }
        .login-card {
            border: 1px solid #dadce0;
            border-radius: 28px; /* Estilo Google Moderno */
            background-color: #ffffff;
            padding: 40px;
        }
        .google-logo {
            font-size: 2.5rem;
            color: #ea4335; /* Rojo Gmail */
        }
        .form-floating > .form-control:focus {
            border-color: #1a73e8;
            box-shadow: 0 0 0 1px #1a73e8;
        }
        .btn-google {
            background-color: #1a73e8;
            border-radius: 24px;
            padding: 10px 24px;
            font-weight: 500;
        }
        .btn-google:hover {
            background-color: #1765cc;
            box-shadow: 0 1px 3px rgba(60,64,67,0.3);
        }
    </style>
</head>
<body>

    <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-12 col-sm-10 col-md-8 col-lg-5 col-xl-4">
                <div class="login-card shadow-sm">
                    
                    <div class="text-center mb-4">
                        <i class="bi bi-envelope-at-fill google-logo mb-2"></i>
                        <h1 class="h3 fw-normal mb-1"><fmt:message key="nav.login" /></h1>
                        <p class="text-secondary"><fmt:message key="login.subtitle" /></p>
                    </div>

                    <% if ("invalid".equals(error)) { %>
                        <div class="alert alert-danger border-0 rounded-4 text-center mb-4" style="background-color: #fce8e6; color: #d93025;">
                            <i class="bi bi-exclamation-circle me-2"></i> <fmt:message key="err.login.invalid" />
                        </div>
                    <% } else if ("system".equals(error)) { %>
                        <div class="alert alert-warning border-0 rounded-4 text-center mb-4" style="background-color: #fef7e0; color: #b06000;">
                            <fmt:message key="err.login.system" />
                        </div>
                    <% } %>

                    <form action="LoginServlet" method="POST">
                        <div class="form-floating mb-3">
                            <input type="text" class="form-control rounded-3" id="username" name="username" placeholder="name@example.com" required>
                            <label for="username"><fmt:message key="form.username" /></label>
                        </div>
                        
                        <div class="form-floating mb-4">
                            <input type="password" class="form-control rounded-3" id="password" name="password" placeholder="Password" required>
                            <label for="password"><fmt:message key="form.password" /></label>
                        </div>
                        
                        <div class="d-flex justify-content-between align-items-center mt-2">
                            <a href="Register.jsp" class="text-decoration-none fw-medium" style="color: #1a73e8;">
                                <fmt:message key="nav.register" />
                            </a>
                            <button type="submit" class="btn btn-primary btn-google px-4">
                                <fmt:message key="btn.login" />
                            </button>
                        </div>
                    </form>
                    
                </div>
                <div class="text-center mt-4">
                    <small class="text-muted"><fmt:message key="app.title" /> &middot; Google Workspace Style</small>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="/WEB-INF/jspf/footer.jspf" %>

</body>
</html>
