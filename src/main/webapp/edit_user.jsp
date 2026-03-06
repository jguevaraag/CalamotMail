<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.exemple.model.User" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    User usuariTarget = (User) request.getAttribute("targetUser");
    java.util.Locale localeActual = (java.util.Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma %>">
<head>
    <title><fmt:message key="app.title" /> - <fmt:message key="admin.edituser.title" /></title>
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
                        <h4 class="mb-0"><fmt:message key="admin.edituser.title" /></h4>
                    </div>
                    
                    <div class="card-body p-4">
                        <form id="editUserForm">
                            <div class="mb-3">
                                <label for="username" class="form-label fw-bold"><fmt:message key="admin.edituser.username" /></label>
                                <input type="text" class="form-control bg-light" id="username" name="username" value="<%= usuariTarget.getNomusuari() %>" readonly>
                                <div class="form-text"><fmt:message key="admin.edituser.username.desc" /></div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="displayName" class="form-label fw-bold"><fmt:message key="admin.edituser.name" /></label>
                                <input type="text" class="form-control" id="displayName" name="displayName" value="<%= usuariTarget.getNom() %>" maxlength="250" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="role" class="form-label fw-bold"><fmt:message key="admin.edituser.role" /></label>
                                <select class="form-select" id="role" name="role">
                                    <option value="Usuari" <%= !usuariTarget.isType() ? "selected" : "" %>>Usuari</option>
                                    <option value="Admin" <%= usuariTarget.isType() ? "selected" : "" %>>Admin</option>
                                </select>
                            </div>

                            <div class="mb-4">
                                <label for="password" class="form-label fw-bold"><fmt:message key="admin.edituser.password" /></label>
                                <input type="password" class="form-control" id="password" name="password" maxlength="100">
                                <div class="form-text"><fmt:message key="admin.edituser.password.desc" /></div>
                            </div>
                            
                            <div class="d-flex justify-content-between align-items-center">
                                <a href="ManageUsersServlet" class="btn btn-outline-secondary px-4 py-2">
                                    <fmt:message key="admin.edituser.btn.cancel" />
                                </a>
                                <button type="button" id="btnUpdate" class="btn text-white px-4 py-2" style="background-color: #81c7e1;">
                                    <i class="bi bi-save"></i> <fmt:message key="admin.edituser.btn.save" />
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
        $(document).ready(function() {
            $('#btnUpdate').click(function() {
                
                if(!$('#displayName').val()) {
                    $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                  .text('El nom a mostrar és obligatori.');
                    return;
                }
                
                $.ajax({
                    type: 'POST',
                    url: 'EditarUserServlet', 
                    data: {
                        username: $('#username').val(),
                        displayName: $('#displayName').val(),
                        role: $('#role').val(),
                        password: $('#password').val() 
                    },
                    dataType: 'json', 
                    success: function(result) {
                        if (result.status === "OK") {
                            $('#resposta').removeClass('d-none alert-danger').addClass('alert-success')
                                          .text(result.message);
                            $('#password').val(''); 
                        } else {
                            $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                          .text(result.message);
                        }
                    },
                    error: function() {
                        $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                      .text('Error de connexió.');
                    }
                });
            });
        });
    </script>
</body>
</html>
