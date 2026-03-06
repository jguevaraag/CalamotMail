<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><fmt:message key="app.title" /> - <fmt:message key="index.title" /></title>
        
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

        <style>
            :root {
                --gmail-bg: #f6f8fc;
                --google-blue: #1a73e8;
                --google-grey: #5f6368;
                --google-border: #dee2e6;
            }

            body {
                background-color: var(--gmail-bg);
                font-family: 'Roboto', sans-serif;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            /* Estilo de tarjeta Google */
            .main-card {
                border: 1px solid var(--google-border);
                border-radius: 2rem; /* Bordes muy redondeados tipo Google */
                background-color: #ffffff;
                transition: box-shadow 0.3s ease;
            }

            .main-card:hover {
                box-shadow: 0 1px 3px 0 rgba(60,64,67,0.30), 0 4px 8px 3px rgba(60,64,67,0.15);
            }

            .brand-icon {
                font-size: 3.5rem;
                color: #ea4335; /* Rojo Gmail */
            }

            .hero-text {
                color: var(--google-grey);
                font-weight: 400;
                line-height: 1.6;
            }

            /* Botones estilo Google */
            .btn-google-primary {
                background-color: var(--google-blue);
                color: white;
                border-radius: 24px;
                padding: 10px 24px;
                font-weight: 500;
                border: none;
            }

            .btn-google-primary:hover {
                background-color: #1765cc;
                box-shadow: 0 1px 2px 0 rgba(60,64,67,0.3), 0 1px 3px 1px rgba(60,64,67,0.15);
                color: white;
            }

            .btn-google-outline {
                background-color: transparent;
                color: var(--google-blue);
                border: 1px solid var(--google-border);
                border-radius: 24px;
                padding: 10px 24px;
                font-weight: 500;
            }

            .btn-google-outline:hover {
                background-color: #f8fafd;
                border-color: #d2e3fc;
            }

            .highlight-box {
                background-color: #e8f0fe;
                color: #1967d2;
                border-radius: 12px;
                padding: 1rem;
                font-weight: 500;
            }

            hr {
                border-top: 1px solid var(--google-border);
                opacity: 0.1;
            }
        </style>
    </head>
    <body>

        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <div class="container py-5 flex-grow-1 d-flex flex-column justify-content-center">
            <div class="row justify-content-center">
                <div class="col-12 col-md-10 col-lg-8 text-center">
                    
                    <div class="mb-5">
                        <i class="bi bi-envelope-paper-heart-fill brand-icon mb-3"></i>
                        <h1 class="display-5 fw-bold text-dark">
                            <fmt:message key="app.title" />
                        </h1>
                        <p class="lead hero-text"><fmt:message key="index.title" /></p>
                    </div>

                    <div class="card main-card shadow-sm">
                        <div class="card-body p-4 p-md-5">
                            <h2 class="h4 fw-bold mb-4" style="color: #202124;">
                                <fmt:message key="index.welcome.title" />
                            </h2>
                            
                            <div class="row justify-content-center mb-4">
                                <div class="col-lg-10">
                                    <p class="hero-text"><fmt:message key="index.welcome.desc1" /></p>
                                    <p class="hero-text"><fmt:message key="index.welcome.desc2" /></p>
                                </div>
                            </div>

                            <div class="highlight-box mb-5 mx-auto" style="max-width: 500px;">
                                <i class="bi bi-info-circle me-2"></i>
                                <span><fmt:message key="index.welcome.desc3" /></span>
                            </div>

                            <hr class="mb-5">

                            <div class="row g-3 justify-content-center">
                                <div class="col-sm-6 col-md-5">
                                    <p class="small text-muted mb-3"><fmt:message key="index.newuser" /></p>
                                    <a href="Register.jsp" class="btn btn-google-outline w-100">
                                        <i class="bi bi-person-plus me-2"></i> <fmt:message key="nav.register" />
                                    </a>
                                </div>
                                <div class="col-sm-6 col-md-5">
                                    <p class="small text-muted mb-3"><fmt:message key="index.hasaccount" /></p>
                                    <a href="Login.jsp" class="btn btn-google-primary w-100">
                                        <i class="bi bi-box-arrow-in-right me-2"></i> <fmt:message key="nav.login" />
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>                               
    </body>
</html>
