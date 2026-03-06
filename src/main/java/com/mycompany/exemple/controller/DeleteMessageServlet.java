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

/**
 *
 * @author javit
 */
@WebServlet(name = "DeleteMessageServlet", urlPatterns = {"/DeleteMessageServlet"})
public class DeleteMessageServlet extends HttpServlet {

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
     * Gestiona la petición POST para eliminar un mensaje recibido de la bandeja de entrada.
     * Verifica la sesión del usuario para garantizar que solo el receptor legítimo
     * pueda borrar su propio mensaje. Retorna el resultado mediante formato JSON.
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
            int id = Integer.parseInt(request.getParameter("id"));

            MailDAO.getInstance().deleteMessage(id, currentUser.getNomusuari());

            answer.setStatus("OK");
            answer.setMessage(messages.getString("msg.success.delete"));

        } catch (Exception ex) {
            ex.printStackTrace();
            answer.setStatus("ERROR");
            answer.setMessage(messages.getString("msg.error.delete"));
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
