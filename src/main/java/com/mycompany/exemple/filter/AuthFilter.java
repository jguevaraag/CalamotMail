/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Filter.java to edit this template
 */
package com.mycompany.exemple.filter;

import com.mycompany.exemple.model.User;
import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author javit
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/*"})
public class AuthFilter implements Filter {

    /**
     * Filtro de seguridad que gestiona la autenticación y autorización de usuarios.
     * Controla el acceso a rutas públicas y privadas, protege la zona de administración 
     * mediante la validación de roles y gestiona las cabeceras de caché del navegador 
     * para asegurar que el contenido sensible no sea accesible tras cerrar la sesión.
     */
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        
        res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); 
        res.setHeader("Pragma", "no-cache"); 
        res.setDateHeader("Expires", 0); 
        
        HttpSession session = req.getSession(false); 
        
        String path = req.getRequestURI();
        String contextPath = req.getContextPath();

        if (path.equals(contextPath) || path.equals(contextPath + "/")) {
            res.sendRedirect(contextPath + "/index.jsp");
            return; 
        }

        String lowerPath = path.toLowerCase();
        
        boolean isPublicRoute = lowerPath.endsWith("login.jsp") || 
                                lowerPath.endsWith("register.jsp") || 
                                lowerPath.endsWith("index.jsp") || 
                                lowerPath.endsWith("loginservlet") || 
                                lowerPath.endsWith("registerservlet") ||
                                lowerPath.endsWith("logoutservlet") || 
                                lowerPath.contains("/css/") || lowerPath.contains("/js/"); 

        boolean isLoggedIn = (session != null && session.getAttribute("userLogat") != null);

        if (isPublicRoute || isLoggedIn) {
            
            boolean isAdminRoute = lowerPath.contains("manageusers") || 
                                   lowerPath.contains("users.jsp") || 
                                   lowerPath.contains("new_user.jsp") || 
                                   lowerPath.contains("createuseradmin") || 
                                   lowerPath.contains("editaruser") || 
                                   lowerPath.contains("edit_user.jsp") || 
                                   lowerPath.contains("deleteuser") || 
                                   lowerPath.contains("ranking"); 
            
            if (isAdminRoute && isLoggedIn) {
                User u = (User) session.getAttribute("userLogat");
                if (!u.isType()) { 
                    res.sendRedirect(contextPath + "/home.jsp");
                    return; 
                }
            }
            
            chain.doFilter(request, response); 
            
        } else {
            res.sendRedirect(contextPath + "/Login.jsp"); 
        }
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void destroy() {}
}
