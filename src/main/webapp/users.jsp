<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.exemple.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Locale" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
    List<User> llista = (List<User>) request.getAttribute("llistaUsuaris");
    User currentUser = (User) session.getAttribute("userLogat");
    
    Locale localeActual = (Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>

<!DOCTYPE html>
<html lang="<%= codiIdioma %>">
<head>
    <title><fmt:message key="app.title" /> - <fmt:message key="admin.users.title" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body class="bg-light">

    <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

    <div class="container py-4">
        <div class="card shadow-sm border-0">
            <div class="card-header text-white py-3 d-flex justify-content-between align-items-center" style="background-color: #81c7e1;">
                <h4 class="mb-0 fw-bold"><fmt:message key="admin.users.title" /></h4>
                <a href="new_user.jsp" class="btn btn-secondary btn-sm shadow-sm">
                    <i class="bi bi-person-plus-fill"></i> <fmt:message key="admin.users.add" />
                </a>
            </div>
            
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="px-4 py-3"><fmt:message key="admin.users.username" /></th>
                                <th><fmt:message key="admin.users.name" /></th>
                                <th><fmt:message key="admin.users.role" /></th>
                                <th class="text-end px-4"><fmt:message key="admin.users.actions" /></th>
                            </tr>
                        </thead>
                        <tbody id="usersTableBody">
                            <% 
                                if (llista != null) {
                                    for(User u : llista) { 
                                        String badgeClass = u.isType() ? "bg-primary" : "bg-secondary";
                                        String roleName = u.isType() ? "Admin" : "Usuari";
                            %>
                            <tr>
                                <td class="px-4 fw-bold"><%= u.getNomusuari() %></td>
                                <td><%= u.getNom() %></td>
                                <td><span class="badge <%= badgeClass %>"><%= roleName %></span></td>
                                <td class="text-end px-4">
                                    <a href="EditarUserServlet?id=<%= u.getNomusuari() %>" class="btn btn-sm btn-info text-white me-1">
                                        <i class="bi bi-pencil-square"></i>
                                    </a>
                                    
                                    <% if (!u.getNomusuari().equals(currentUser.getNomusuari())) { %>
                                        <button type="button" class="btn btn-sm btn-danger btn-delete-user" data-username="<%= u.getNomusuari() %>">
                                            <i class="bi bi-trash-fill"></i>
                                        </button>
                                    <% } else { %>
                                        <button type="button" class="btn btn-sm btn-outline-danger disabled" title="No et pots esborrar a tu mateix">
                                            <i class="bi bi-trash-fill"></i>
                                        </button>
                                    <% } %>
                                </td>
                            </tr>
                            <% 
                                    }
                                } 
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="/WEB-INF/jspf/footer.jspf" %>
    
    <script>
        $(document).ready(function() {
            
            $('#usersTableBody').on('click', '.btn-delete-user', function() {
                
                var targetUser = $(this).data('username');
                var rowElement = $(this).closest('tr');
                var confirmMsg = '<fmt:message key="msg.confirm.delete.user" />';
                
                if (confirm(confirmMsg + " (@" + targetUser + ")")) {
                    $.ajax({
                        type: 'POST',
                        url: 'DeleteUserServlet',
                        data: { username: targetUser },
                        dataType: 'json',
                        
                        success: function(result) {
                            if (result.status === "OK") {
                                alert(result.message);
                                rowElement.fadeOut(400, function() { $(this).remove(); });
                            } else {
                                alert(result.message);
                            }
                        },
                        error: function() {
                            alert("Error de connexió en esborrar usuari.");
                        }
                    });
                }
            });
        });
    </script>
</body>
</html>
