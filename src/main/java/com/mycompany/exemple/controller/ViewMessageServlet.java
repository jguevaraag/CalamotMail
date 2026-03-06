/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.exemple.controller;

import com.mycompany.exemple.dao.MailDAO;
import com.mycompany.exemple.model.Log;
import com.mycompany.exemple.model.Message;
import com.mycompany.exemple.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author javit
 */
@WebServlet(name = "ViewMessageServlet", urlPatterns = {"/ViewMessageServlet"})
public class ViewMessageServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    /**
     * Gestiona la visualización detallada de un mensaje. Recupera el mensaje
     * por su identificador, verifica que el usuario actual sea el destinatario
     * legítimo y, en caso de ser la primera lectura, actualiza el estado en la
     * base de datos y registra el evento de lectura (Log tipo 'R').
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("userLogat");

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Message msg = MailDAO.getInstance().getMessageById(id);

            if (msg != null && msg.getReceptor().getNomusuari().equals(currentUser.getNomusuari())) {

                if (!msg.isIs_read()) {
                    MailDAO.getInstance().markMessageAsRead(id);

                    Log readLog = new Log(currentUser, "R", LocalDateTime.now());
                    MailDAO.getInstance().insertLog(readLog);

                    msg.setIs_read(true);
                }

                request.setAttribute("missatgeLlegit", msg);
                request.getRequestDispatcher("ViewMessage.jsp").forward(request, response);

            } else {

                response.sendRedirect("inbox.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("inbox.jsp");
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
