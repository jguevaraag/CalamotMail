<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><fmt:message key="app.title" /> - <fmt:message key="nav.register" /></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

        <style>
            body {
                background-color: #f6f8fc;
                font-family: 'Roboto', sans-serif;
            }
            .register-card {
                border: 1px solid #dadce0;
                border-radius: 24px;
                background-color: #ffffff;
                overflow: hidden;
            }
            .brand-icon {
                font-size: 2.5rem; 
                color: #1a73e8;
            }
            .btn-google-primary {
                background-color: #1a73e8;
                border-radius: 24px;
                padding: 10px 24px;
                font-weight: 500;
                color: white;
                border: none;
            }
            .form-label {
                font-size: 0.9rem;
                font-weight: 500;
                color: #3c4043;
            }
            .input-group-text {
                background-color: transparent;
                border-right: none;
                color: #5f6368;
            }
            .form-control {
                border-left: none;
            }
            .form-control:focus {
                box-shadow: none;
                border-color: #dee2e6;
            }
            .input-group:focus-within {
                border: 2px solid #1a73e8;
                border-radius: 8px;
            }
            .input-group:focus-within .input-group-text, 
            .input-group:focus-within .form-control {
                border: none;
            }
        </style>
    </head>
    <body>
        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-12 col-md-10 col-lg-8 col-xl-6">
                    <div class="card register-card shadow-sm">
                        <div class="row g-0">
                            <div class="col-md-12 p-5">
                                <div class="mb-4">
                                    <h2 class="h3 fw-normal mb-1"><fmt:message key="nav.register" /></h2>
                                    <p class="text-muted">Crea la teva identitat a <fmt:message key="app.title" /></p>
                                </div>

                                <form id="registerForm">
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="nom_usuari" class="form-label"><fmt:message key="form.username" /></label>
                                            <div class="input-group border rounded">
                                                <span class="input-group-text"><i class="bi bi-at"></i></span>
                                                <input type="text" class="form-control" id="nom_usuari" name="nom_usuari" maxlength="10" placeholder="alu1234" required>
                                            </div>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label for="nom" class="form-label"><fmt:message key="form.displayname" /></label>
                                            <div class="input-group border rounded">
                                                <span class="input-group-text"><i class="bi bi-person"></i></span>
                                                <input type="text" class="form-control" id="nom" name="nom" maxlength="50" placeholder="Nom Complet" required>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row mt-2">
                                        <div class="col-md-6 mb-3">
                                            <label for="pass" class="form-label"><fmt:message key="form.password" /></label>
                                            <div class="input-group border rounded">
                                                <span class="input-group-text"><i class="bi bi-lock"></i></span>
                                                <input type="password" class="form-control" id="pass" name="pass" maxlength="10" placeholder="••••••••" required>
                                            </div>
                                        </div>
                                        <div class="col-md-6 mb-4">
                                            <label for="verifyPass" class="form-label"><fmt:message key="form.verify" /></label>
                                            <div class="input-group border rounded">
                                                <span class="input-group-text"><i class="bi bi-check-circle"></i></span>
                                                <input type="password" class="form-control" id="verifyPass" name="verifyPass" maxlength="10" placeholder="••••••••" required>
                                            </div>
                                        </div>
                                    </div>

                                    <div id="resposta" class="mb-4 text-center rounded-3 p-2" style="display:none;"></div>

                                    <div class="d-flex justify-content-between align-items-center">
                                        <a href="Login.jsp" class="text-decoration-none fw-medium" style="color: #1a73e8;">
                                            <fmt:message key="index.hasaccount" />
                                        </a>
                                        <button type="button" class="btn btn-google-primary px-4 shadow-sm" id="btnRegister">
                                            <fmt:message key="btn.register" />
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>
        
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script>
        $(document).ready(function() {
            $('#btnRegister').click(function() {
                var $respostaDiv = $('#resposta');
                $respostaDiv.hide().removeClass('alert alert-success alert-danger').text('');
                
                var nom_usuari = $('#nom_usuari').val();
                var nom = $('#nom').val();
                var pass = $('#pass').val();
                var verifyPass = $('#verifyPass').val();
                
                var $btn = $(this);
                var originalText = $btn.html();
                $btn.prop('disabled', true).html('<span class="spinner-border spinner-border-sm" role="status"></span>');
                
                $.ajax({
                    type: 'POST',
                    url: 'RegisterServlet',
                    data: {
                        username: nom_usuari,
                        displayName: nom,
                        password: pass,
                        verifyPassword: verifyPass
                    },
                    dataType: 'json',
                    success: function(result) {
                        $respostaDiv.text(result.message);
                        if(result.status === "OK") {
                            $respostaDiv.addClass('alert alert-success border-0').fadeIn();
                            $('#registerForm')[0].reset();
                            setTimeout(function() { window.location.href = "Login.jsp"; }, 1500);
                        } else {
                            $respostaDiv.addClass('alert alert-danger border-0').fadeIn();
                            $btn.prop('disabled', false).html(originalText);
                        }
                    },
                    error: function(jqXHR, textStatus) {
                        $respostaDiv.addClass('alert alert-danger border-0').text("Error: " + textStatus).fadeIn();
                        $btn.prop('disabled', false).html(originalText);
                    }
                });
            });
        });
        </script>
    </body>
</html>
