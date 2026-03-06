/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.exemple.controller;

import com.google.gson.Gson;
import com.mycompany.exemple.dao.MailDAO;
import com.mycompany.exemple.exceptions.MailException;
import com.mycompany.exemple.model.AnswerTo;
import com.mycompany.exemple.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.Locale;
import java.util.ResourceBundle;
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
@WebServlet(name = "RegisterServlet", urlPatterns = {"/RegisterServlet"})
public class RegisterServlet extends HttpServlet {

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
     * Gestiona el registro público de nuevos usuarios.
     * Captura los datos enviados por AJAX, valida la integridad de la contraseña,
     * aplica el cifrado mediante BCrypt y persiste al nuevo usuario con rol predeterminado.
     * Devuelve una respuesta JSON traducida según el Locale de la sesión.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession();
        Locale locale = (Locale) session.getAttribute("currentLocale");
        if (locale == null) {
            locale = request.getLocale();
        }
        
        ResourceBundle traduccion = ResourceBundle.getBundle("com.mycompany.exemple.i18n.messages", locale);
        AnswerTo answer = new AnswerTo("", "");
        Gson gson = new Gson();
        
        try {
            String username = request.getParameter("username");
            String displayName = request.getParameter("displayName");
            String password = request.getParameter("password");
            String verifyPassword = request.getParameter("verifyPassword");

            if (password == null || !password.equals(verifyPassword)) {
                throw new MailException("err.password.mismatch");
            }

            String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

            User u = new User(username, displayName, hashedPassword, false);
            MailDAO.getInstance().insertUser(u);

            answer.setStatus("OK");
            answer.setMessage(traduccion.getString("msg.success.register"));

        } catch (MailException ex) {
            answer.setStatus("ERROR");
            answer.setMessage(traduccion.getString(ex.getMessage()));
        } catch (Exception ex) {
            ex.printStackTrace();
            answer.setStatus("ERROR");
            answer.setMessage(traduccion.getString("err.login.system"));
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
