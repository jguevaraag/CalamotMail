<%@page import="java.util.Locale"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    Locale localeActual = (Locale) session.getAttribute("currentLocale");
    String codiIdioma = (localeActual != null) ? localeActual.getLanguage() : "ca";
%>
<!DOCTYPE html>
<html lang="<%= codiIdioma%>">
    <head>
        <title><fmt:message key="app.title" /> - <fmt:message key="inbox.title" /></title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    </head>
    <body class="bg-light">

        <%@ include file="/WEB-INF/jspf/navbar.jspf" %>

        <style>
            .inbox-container {
                background: white;
                border-radius: 16px;
                border: 1px solid #e0e0e0;
                overflow: hidden;
            }
            .table-hover tbody tr:hover {
                background-color: #f2f6fc !important;
                box-shadow: inset 1px 0 0 #1a73e8;
                cursor: pointer;
            }
            .unread-row {
                background-color: #ffffff;
                font-weight: 700 !important;
                color: #202124;
            }
            .read-row {
                background-color: #ffffff;
                color: #5f6368;
            }
            .btn-action {
                border-radius: 8px;
                transition: 0.2s;
            }
            .btn-action:hover {
                background-color: #e9ecef;
            }
        </style>

        <div class="container py-4">
            <div class="d-flex align-items-center mb-4">
                <h4 class="mb-0 fw-normal"><i class="bi bi-inbox-fill text-primary me-2"></i> <fmt:message key="inbox.title" /></h4>
                <button onclick="location.reload()" class="btn btn-light ms-3 btn-sm rounded-pill border"><i class="bi bi-arrow-clockwise"></i></button>
            </div>

            <div class="inbox-container shadow-sm">
                <div id="tableState" class="d-none">
                    <table class="table align-middle mb-0">
                        <tbody id="inboxTableBody">
                        </tbody>
                    </table>
                </div>
                <%-- Estado vacío --%>
                <div id="emptyState" class="text-center p-5 d-none">
                    <img src="https://ssl.gstatic.com/ui/v1/icons/mail/empty/zero_inbox_2x.png" width="200" class="mb-3 opacity-50">
                    <p class="text-muted"><fmt:message key="inbox.empty" /></p>
                </div>
            </div>
        </div>

        <%@ include file="/WEB-INF/jspf/footer.jspf" %>

        <script>
            $(document).ready(function () {
                loadInbox();

                function loadInbox() {
                    $.ajax({
                        url: 'InboxServlet',
                        type: 'GET',
                        dataType: 'json',
                        success: function (messages) {
                            const tbody = $('#inboxTableBody');
                            tbody.empty();

                            if (!messages || messages.length === 0) {
                                $('#emptyState').removeClass('d-none');
                                $('#tableState').addClass('d-none');
                            } else {
                                $('#emptyState').addClass('d-none');
                                $('#tableState').removeClass('d-none');


                                let titleVeure = "<fmt:message key='inbox.btn.view' />";
                                let titleEsborrar = "<fmt:message key='inbox.btn.delete' />";

                                messages.forEach(function (m) {

                                    let rowClass = m.is_read ? "" : "fw-bold text-dark";

                                    let id = m.idmessage;
                                    let remitent = m.emisor ? m.emisor.nomusuari : "Desconegut";
                                    let assumpte = m.subject;
                                    let dataHora = m.data_sent;

                                    let tr = `
                                        <tr class="\${rowClass}">
                                            <td class="px-4">\${remitent}</td>
                                            <td>\${assumpte}</td>
                                            <td>\${dataHora}</td>
                                            <td class="text-end px-4">
                                                <a href="ViewMessageServlet?id=\${id}" class="btn btn-sm btn-info text-white me-1 rounded-1" title="\${titleVeure}">
                                                    <i class="bi bi-eye"></i>
                                                </a>
                                                <button type="button" class="btn btn-sm btn-danger btn-delete rounded-1" data-id="\${id}" title="\${titleEsborrar}" style="background-color: #f48fb1; border: none;">
                                                    <i class="bi bi-trash"></i>
                                                </button>
                                            </td>
                                        </tr>
                                    `;
                                    tbody.append(tr);
                                });
                            }
                        },
                        error: function () {
                            console.error("Error al cargar la bandeja de entrada.");
                        }
                    });
                }

                $('#inboxTableBody').on('click', '.btn-delete', function () {

                    var messageId = $(this).data('id');
                    var rowElement = $(this).closest('tr');


                    var confirmMsg = '<fmt:message key="msg.confirm.delete" />';
                    var errorMsg = '<fmt:message key="msg.error.delete" />';

                    if (confirm(confirmMsg)) {

                        $.ajax({
                            type: 'POST',
                            url: 'DeleteMessageServlet',
                            data: {id: messageId},
                            dataType: 'json',

                            success: function (result) {
                                if (result.status === "OK") {
                                    alert(result.message);


                                    rowElement.fadeOut(400, function () {
                                        $(this).remove();
                                        if ($('#inboxTableBody tr').length === 0) {
                                            $('#tableState').addClass('d-none');
                                            $('#emptyState').removeClass('d-none');
                                        }
                                    });
                                } else {
                                    alert(result.message);
                                }
                            },
                            error: function () {
                                alert(errorMsg);
                            }
                        });
                    }
                });
            });
        </script>
    </body>
</html>
