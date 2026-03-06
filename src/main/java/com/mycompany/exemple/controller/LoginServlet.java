/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.exemple.controller;

import com.mycompany.exemple.dao.MailDAO;
import com.mycompany.exemple.model.Log;
import com.mycompany.exemple.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author javit
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    /**
     * Gestiona la petición POST para la autenticación de usuarios.
     * Valida las credenciales contra la base de datos utilizando BCrypt,
     * inicializa la sesión del usuario, recupera la fecha de su último acceso
     * y registra el evento de inicio de sesión (Log tipo 'I') en el sistema.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        String username = request.getParameter("username");
        String passwordPla = request.getParameter("password");

        try {
            User user = MailDAO.getInstance().getUserByUsername(username);

            if (user != null && BCrypt.checkpw(passwordPla, user.getPassword())) {

                HttpSession session = request.getSession();
                session.setAttribute("userLogat", user);

                Date lastAccess = MailDAO.getInstance().getLastLoginDate(user.getNomusuari());
                session.setAttribute("lastLoginDate", lastAccess);

                Log loginLog = new Log(user, "I", LocalDateTime.now());
                MailDAO.getInstance().insertLog(loginLog);

                response.sendRedirect("home.jsp");

            } else {
                response.sendRedirect("Login.jsp?error=invalid");
            }

        } catch (ClassNotFoundException | SQLException ex) {
            ex.printStackTrace();
            response.sendRedirect("Login.jsp?error=system");
        }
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
