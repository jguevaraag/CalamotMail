<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    java.util.Locale localeActual = (java.util.Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma%>">
    <head>
        <title><fmt:message key="app.title" /> - <fmt:message key="admin.newuser.title" /></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    </head>
    <body class="bg-light">

        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <div class="container py-5">
            <div class="row justify-content-center">
                <div class="col-12 col-md-8 col-lg-6">
                    <div class="card shadow-sm border-0">
                        <div class="card-header text-white py-3" style="background-color: #727272;">
                            <h4 class="mb-0"><fmt:message key="admin.newuser.title" /></h4>
                        </div>

                        <div class="card-body p-4">
                            <form id="newUserForm">
                                <div class="mb-3">
                                    <label for="username" class="form-label text-muted"><fmt:message key="admin.newuser.username" /></label>
                                    <input type="text" class="form-control" id="username" name="username" maxlength="10" required>
                                </div>

                                <div class="mb-3">
                                    <label for="displayName" class="form-label text-muted"><fmt:message key="admin.newuser.name" /></label>
                                    <input type="text" class="form-control" id="displayName" name="displayName" maxlength="250" required>
                                </div>

                                <div class="mb-3">
                                    <label for="password" class="form-label text-muted"><fmt:message key="admin.newuser.password" /></label>
                                    <input type="password" class="form-control" id="password" name="password" maxlength="100" required>
                                </div>

                                <div class="mb-4">
                                    <label for="role" class="form-label text-muted"><fmt:message key="admin.newuser.role" /></label>
                                    <select class="form-select" id="role" name="role" required>
                                        <option value="Admin">Admin</option>
                                        <option value="Usuari" selected>Usuari</option>
                                    </select>
                                </div>

                                <div class="d-flex justify-content-between align-items-center">
                                    <a href="ManageUsersServlet" class="btn btn-outline-secondary px-4 py-2">
                                        <fmt:message key="admin.newuser.btn.cancel" />
                                    </a>
                                    <button type="button" id="btnCreate" class="btn text-white px-4 py-2" style="background-color: #81c7e1;">
                                        <fmt:message key="admin.newuser.btn.create" />
                                    </button>
                                </div>
                            </form>

                            <div id="resposta" class="alert d-none mt-3" role="alert"></div>

                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>

        <script>
            $(document).ready(function () {
                $('#btnCreate').click(function () {


                    if (!$('#username').val() || !$('#displayName').val() || !$('#password').val()) {
                        $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                .text('Siusplau, omple tots els camps.');
                        return;
                    }

                    $.ajax({
                        type: 'POST',
                        url: 'CreateUserAdminServlet',
                        data: {
                            username: $('#username').val(),
                            displayName: $('#displayName').val(),
                            password: $('#password').val(),
                            role: $('#role').val()
                        },
                        dataType: 'json',
                        success: function (result) {
                            if (result.status === "OK") {
                                $('#resposta').removeClass('d-none alert-danger').addClass('alert-success')
                                        .text(result.message);
                                $('#newUserForm').trigger("reset");


                                setTimeout(function () {
                                    window.location.href = "ManageUsersServlet";
                                }, 1500);
                            } else {
                                $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                        .text(result.message);
                            }
                        },
                        error: function () {
                            $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                    .text('Error de connexió amb el servidor.');
                        }
                    });
                });
            });
        </script>
    </body>
</html>
