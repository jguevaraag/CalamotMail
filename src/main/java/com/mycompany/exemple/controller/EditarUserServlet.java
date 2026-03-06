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
@WebServlet(name = "EditarUserServlet", urlPatterns = {"/EditarUserServlet"})
public class EditarUserServlet extends HttpServlet {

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
     * Gestiona la petición GET para cargar los datos de un usuario específico.
     * Recupera la información del usuario mediante su identificador y la envía 
     * a la vista de edición. Si el usuario no existe o hay un error, redirige 
     * al panel de gestión.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String id = request.getParameter("id"); 
            User targetUser = MailDAO.getInstance().getReceptorByNomUsuari(id); 
            
            if (targetUser != null) {
                request.setAttribute("targetUser", targetUser);
                request.getRequestDispatcher("edit_user.jsp").forward(request, response);
            } else {
                response.sendRedirect("ManageUsersServlet");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ManageUsersServlet");
        }
    }

    /**
     * Gestiona la petición POST para actualizar los datos de un usuario.
     * Recibe los datos vía AJAX, verifica si es necesario actualizar y encriptar 
     * una nueva contraseña, ejecuta la actualización en la base de datos y 
     * retorna un objeto JSON con el estado de la operación.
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
            String roleStr = request.getParameter("role"); 
            String newPassword = request.getParameter("password");

            boolean isAdmin = "Admin".equals(roleStr);

            boolean updatePassword = (newPassword != null && !newPassword.trim().isEmpty());
            String hashedPass = "";
            
            if (updatePassword) {
                hashedPass = BCrypt.hashpw(newPassword, BCrypt.gensalt());
            }

            User userToUpdate = new User(username, displayName, hashedPass, isAdmin);
            MailDAO.getInstance().updateUser(userToUpdate, updatePassword);

            answer.setStatus("OK");
            answer.setMessage(messages.getString("msg.success.update"));

        } catch (Exception ex) {
            ex.printStackTrace();
            answer.setStatus("ERROR");
            answer.setMessage(messages.getString("msg.error.update"));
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
