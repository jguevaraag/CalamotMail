/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.exemple.controller;

import com.google.gson.Gson;
import com.mycompany.exemple.dao.MailDAO;
import com.mycompany.exemple.model.AnswerTo;
import com.mycompany.exemple.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Locale;
import java.util.ResourceBundle;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author javit
 */
@WebServlet(name = "CreateUserAdminServlet", urlPatterns = {"/CreateUserAdminServlet"})
public class CreateUserAdminServlet extends HttpServlet {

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
     * Gestiona la petición POST para crear un nuevo usuario desde el panel de administrador.
     * Recibe los datos vía AJAX, procesa la encriptación de la contraseña, realiza la 
     * inserción mediante el DAO y devuelve un objeto JSON con el estado de la operación.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        Locale locale = (Locale) request.getSession().getAttribute("currentLocale");
        if (locale == null) {
            locale = request.getLocale();
        }
        ResourceBundle messages = ResourceBundle.getBundle("com.mycompany.exemple.i18n.messages", locale);

        AnswerTo answer = new AnswerTo("", "");
        Gson gson = new Gson();

        try {
            String username = request.getParameter("username");
            String displayName = request.getParameter("displayName");
            String passwordPla = request.getParameter("password");
            String roleStr = request.getParameter("role");

            boolean isAdmin = "Admin".equals(roleStr);
            String hashedPassword = BCrypt.hashpw(passwordPla, BCrypt.gensalt());

            User newUser = new User(username, displayName, hashedPassword, isAdmin);
            MailDAO.getInstance().insertUser(newUser);

            answer.setStatus("OK");
            answer.setMessage(messages.getString("msg.success.register")); 

        } catch (Exception ex) {
            ex.printStackTrace();
            answer.setStatus("ERROR");
            answer.setMessage(messages.getString(ex.getMessage()));
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(gson.toJson(answer));
        out.flush();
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
