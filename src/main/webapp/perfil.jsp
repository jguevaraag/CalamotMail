<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.exemple.model.User" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    User usuari = (User) session.getAttribute("userLogat");
    java.util.Locale localeActual = (java.util.Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma%>">
    <head>
        <title><fmt:message key="app.title" /> - <fmt:message key="profile.title" /></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <style>
            .profile-header {
                background-color: #8da4b4;
                color: white;
            }
        </style>
    </head>
    <body class="bg-light">

        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <div class="container py-5">
            <div class="text-center mb-5">
                <div class="mx-auto bg-primary text-white rounded-circle d-flex align-items-center justify-content-center mb-3 shadow" style="width: 80px; height: 80px; font-size: 2rem;">
                    <%= usuari.getNom().substring(0, 1)%>
                </div>
                <h2 class="fw-normal">Benvingut, <%= usuari.getNom()%></h2>
                <p class="text-muted">Gestiona la teva informació i la seguretat</p>
            </div>

            <div class="row justify-content-center">
                <div class="col-lg-6">
                    <div class="card border-0 shadow-sm rounded-4 p-4 mb-4">
                        <h5 class="mb-4 text-primary"><i class="bi bi-person-lines-fill me-2"></i>Dades Personals</h5>
                        <form id="formName">
                        </form>
                    </div>
                    <div class="card border-0 shadow-sm rounded-4 p-4">
                        <h5 class="mb-4 text-danger"><i class="bi bi-shield-lock-fill me-2"></i>Seguretat</h5>
                    </div>
                </div>
            </div>
        </div>

        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-12 col-md-8 col-lg-6">

                    <h2 class="mb-4 text-secondary"><i class="bi bi-person-circle"></i> <fmt:message key="profile.title" /></h2>

                    <div class="card shadow-sm border-0 mb-4">
                        <div class="card-header profile-header py-2">
                            <h6 class="mb-0"><fmt:message key="profile.personal" /></h6>
                        </div>
                        <div class="card-body p-4">
                            <form id="formName">
                                <div class="mb-3">
                                    <label class="form-label fw-bold"><fmt:message key="profile.username" /></label>
                                    <input type="text" class="form-control bg-light" value="<%= usuari.getNomusuari()%>" readonly>
                                </div>
                                <div class="mb-4">
                                    <label for="displayName" class="form-label fw-bold"><fmt:message key="profile.name" /></label>
                                    <input type="text" class="form-control" id="displayName" value="<%= usuari.getNom()%>" required>
                                </div>
                                <button type="button" id="btnUpdateName" class="btn btn-secondary text-white">
                                    <i class="bi bi-person-check-fill"></i> <fmt:message key="profile.btn.name" />
                                </button>
                            </form>
                            <div id="resName" class="alert d-none mt-3 mb-0 py-2" role="alert"></div>
                        </div>
                    </div>

                    <div class="card shadow-sm border-0">
                        <div class="card-header profile-header py-2">
                            <h6 class="mb-0"><fmt:message key="profile.security" /></h6>
                        </div>
                        <div class="card-body p-4">
                            <form id="formPassword">
                                <div class="mb-3">
                                    <label for="pass1" class="form-label fw-bold"><fmt:message key="profile.pass.new" /></label>
                                    <input type="password" class="form-control" id="pass1" maxlength="100" required>
                                </div>
                                <div class="mb-4">
                                    <label for="pass2" class="form-label fw-bold"><fmt:message key="profile.pass.verify" /></label>
                                    <input type="password" class="form-control" id="pass2" maxlength="100" required>
                                </div>
                                <button type="button" id="btnUpdatePass" class="btn text-white" style="background-color: #f4b4c6;">
                                    <i class="bi bi-key-fill"></i> <fmt:message key="profile.btn.pass" />
                                </button>
                            </form>
                            <div id="resPass" class="alert d-none mt-3 mb-0 py-2" role="alert"></div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>

        <script>
            $(document).ready(function () {

                $('#btnUpdateName').click(function () {
                    var newName = $('#displayName').val();
                    if (newName.trim() === '')
                        return;

                    $.ajax({
                        type: 'POST',
                        url: 'ProfileServlet',
                        data: {
                            action: 'updateName',
                            displayName: newName
                        },
                        dataType: 'json',
                        success: function (result) {
                            if (result.status === "OK") {
                                $('#resName').removeClass('d-none alert-danger').addClass('alert-success').text(result.message);

                                setTimeout(function () {
                                    location.reload();
                                }, 1000);
                            } else {
                                $('#resName').removeClass('d-none alert-success').addClass('alert-danger').text(result.message);
                            }
                        },
                        error: function () {
                            $('#resName').removeClass('d-none alert-success').addClass('alert-danger').text('Error de connexió.');
                        }
                    });
                });


                $('#btnUpdatePass').click(function () {
                    var p1 = $('#pass1').val();
                    var p2 = $('#pass2').val();


                    if (p1 !== p2) {

                        var errorMsg = '<fmt:message key="msg.error.pass.mismatch" />';
                        $('#resPass').removeClass('d-none alert-success').addClass('alert-danger').text(errorMsg);
                        return;
                    }
                    if (p1.length === 0)
                        return;

                    $.ajax({
                        type: 'POST',
                        url: 'ProfileServlet',
                        data: {
                            action: 'updatePassword',
                            pass1: p1,
                            pass2: p2
                        },
                        dataType: 'json',
                        success: function (result) {
                            if (result.status === "OK") {
                                $('#resPass').removeClass('d-none alert-danger').addClass('alert-success').text(result.message);
                                $('#formPassword')[0].reset();
                            } else {
                                $('#resPass').removeClass('d-none alert-success').addClass('alert-danger').text(result.message);
                            }
                        },
                        error: function () {
                            $('#resPass').removeClass('d-none alert-success').addClass('alert-danger').text('Error de connexió.');
                        }
                    });
                });
            });
        </script>
    </body>
</html>
