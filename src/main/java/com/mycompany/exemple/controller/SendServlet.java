/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.exemple.controller;

import com.google.gson.Gson;
import com.mycompany.exemple.dao.MailDAO;
import com.mycompany.exemple.model.AnswerTo;
import com.mycompany.exemple.model.Log;
import com.mycompany.exemple.model.Message;
import com.mycompany.exemple.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.util.List;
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
@WebServlet(name = "SendServlet", urlPatterns = {"/SendServlet"})
public class SendServlet extends HttpServlet {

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
     * Prepara el formulario de envío de mensajes.
     * Recupera la lista de todos los usuarios del sistema para cargar el 
     * selector de destinatarios en la vista Send.jsp.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         try {
            List<User> userList = MailDAO.getInstance().getAllUsers();
            request.setAttribute("userList", userList);
            request.getRequestDispatcher("Send.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home.jsp");
        }
    }

    /**
     * Procesa el envío de un nuevo mensaje de forma asíncrona.
     * Captura los datos del formulario, persiste el mensaje en la base de datos,
     * registra el evento de creación en la tabla de logs (tipo 'C') y 
     * retorna la respuesta en formato JSON.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User sender = (User) session.getAttribute("userLogat");
        Locale locale = (Locale) session.getAttribute("currentLocale");
        
        if(locale == null) {
            locale = request.getLocale();
        }
        ResourceBundle messages = ResourceBundle.getBundle("com.mycompany.exemple.i18n.messages", locale);

        AnswerTo answer = new AnswerTo("", "");
        Gson gson = new Gson();

        try {
            String receiverNom = request.getParameter("receiver");
            User receptor = MailDAO.getInstance().getReceptorByNomUsuari(receiverNom);
            String subject = request.getParameter("subject");
            String body = request.getParameter("body");

            Message msg = new Message(sender, receptor, subject, body, LocalDateTime.now(), false);
            MailDAO.getInstance().insertMessage(msg);

            Log createLog = new Log(sender, "C", LocalDateTime.now());
            MailDAO.getInstance().insertLog(createLog);

            answer.setStatus("OK");
            answer.setMessage(messages.getString("msg.success.send"));

        } catch (Exception ex) {
            ex.printStackTrace();
            answer.setStatus("ERROR");
            answer.setMessage(messages.getString("err.db.connection"));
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
