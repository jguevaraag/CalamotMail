<%@page import="com.mycompany.exemple.model.User"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    List<User> llistaUsuaris = (List<User>) request.getAttribute("userList");
    User currentUser = (User) session.getAttribute("userLogat");
%>

<!DOCTYPE html>
<html>
    <head>
        <title><fmt:message key="app.title" /> - <fmt:message key="send.title" /></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    </head>
    <body class="bg-light">

        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <div class="container py-4">
            <div class="row justify-content-center">
                <div class="col-12 col-lg-8">

                    <h3 class="text-secondary mb-4"><fmt:message key="send.title" /></h3>

                    <div class="card shadow-sm border-0 mb-4">
                        <div class="card-body p-4">
                            <form id="sendForm">

                                <div class="mb-3">
                                    <label for="receiver" class="form-label fw-bold"><fmt:message key="send.receiver" /></label>
                                    <select class="form-select" id="receiver" name="receiver" required>
                                        <option value="" disabled selected><fmt:message key="send.select" /></option>
                                        <%
                                            if (llistaUsuaris != null) {
                                                for (User u : llistaUsuaris) {

                                                    if (!u.getNomusuari().equals(currentUser.getNomusuari())) {
                                        %>
                                        <option value="<%= u.getNomusuari()%>">
                                            <%= u.getNom()%> (<%= u.getNomusuari()%>)
                                        </option>
                                        <%
                                                    }
                                                }
                                            }
                                        %>
                                    </select>
                                </div>


                                <div class="mb-3">
                                    <label for="subject" class="form-label fw-bold"><fmt:message key="send.subject" /></label>
                                    <input type="text" class="form-control" id="subject" name="subject" required>
                                </div>


                                <div class="mb-4">
                                    <label for="body" class="form-label fw-bold"><fmt:message key="send.body" /></label>
                                    <textarea class="form-control" id="body" name="body" rows="6" required></textarea>
                                </div>

                                <div class="d-flex justify-content-end">
                                    <button type="button" id="btnSend" class="btn btn-secondary px-4 py-2">
                                        <i class="bi bi-send-fill"></i> <fmt:message key="send.btn" />
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>

                    <!-- Contenedor para la respuesta AJAX -->
                    <div id="resposta" class="alert d-none" role="alert"></div>

                </div>
            </div>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>

        <!-- Lógica AJAX -->
        <script>
            $(document).ready(function () {
                $('#btnSend').click(function () {

                    if (!$('#receiver').val() || !$('#subject').val() || !$('#body').val()) {
                        $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                .text("Siusplau, omple tots els camps abans d'enviar.");
                        return;
                    }

                    $.ajax({
                        type: 'POST',
                        url: 'SendServlet',
                        data: {
                            receiver: $('#receiver').val(),
                            subject: $('#subject').val(),
                            body: $('#body').val()
                        },
                        dataType: 'json',
                        success: function (result) {
                            $('#resposta').removeClass('d-none alert-danger').addClass('alert-success')
                                    .text(result.message);
                            if (result.status === "OK") {
                                $('#sendForm').reset();
                            }
                        },
                        error: function () {
                            $('#resposta').removeClass('d-none alert-success').addClass('alert-danger')
                                    .text("Error de connexió.");
                        }
                    });
                });
            });
        </script>
    </body>
</html>
