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
import javax.servlet.http.HttpSession;
import org.mindrot.jbcrypt.BCrypt;

/**
 *
 * @author javit
 */
@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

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
     * Gestiona las peticiones POST asíncronas para actualizar el perfil del usuario.
     * Soporta dos acciones ('action'): 'updateName' para modificar el nombre público
     * y 'updatePassword' para cambiar la credencial de acceso (con comprobación y encriptación).
     * Retorna el resultado de la operación en formato JSON.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("userLogat");
        Locale locale = (Locale) session.getAttribute("currentLocale");
        
        if (locale == null) {
            locale = request.getLocale();
        }
        ResourceBundle messages = ResourceBundle.getBundle("com.mycompany.exemple.i18n.messages", locale);

        AnswerTo answer = new AnswerTo("", "");
        Gson gson = new Gson();

        try {
            String action = request.getParameter("action");

            if ("updateName".equals(action)) {
                String newName = request.getParameter("displayName");
                currentUser.setNom(newName); 
                
                MailDAO.getInstance().updateUser(currentUser, false);
                session.setAttribute("userLogat", currentUser);
                
                answer.setStatus("OK");
                answer.setMessage(messages.getString("msg.success.profile"));

            } else if ("updatePassword".equals(action)) {
                String pass1 = request.getParameter("pass1");
                String pass2 = request.getParameter("pass2");

                if (pass1 != null && pass1.equals(pass2)) {
                    String hashedPass = BCrypt.hashpw(pass1, BCrypt.gensalt());
                    currentUser.setPassword(hashedPass); 
                    
                    MailDAO.getInstance().updateUser(currentUser, true);
                    session.setAttribute("userLogat", currentUser);
                    
                    answer.setStatus("OK");
                    answer.setMessage(messages.getString("msg.success.profile"));
                } else {
                    answer.setStatus("ERROR");
                    answer.setMessage(messages.getString("msg.error.pass.mismatch"));
                }
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            answer.setStatus("ERROR");
            answer.setMessage(messages.getString("err.login.system"));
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
