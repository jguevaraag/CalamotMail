/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Filter.java to edit this template
 */
package com.mycompany.exemple.filter;

import java.io.IOException;
import java.util.Locale;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.servlet.jsp.jstl.core.Config;

@WebFilter(filterName = "LanguageFilter", urlPatterns = {"/*"})
public class LanguageFilter implements Filter {
    
    /**
     * Gestiona la internacionalització de l'aplicació mitjançant un filtre.
     * S'encarrega de detectar l'idioma sol·licitat per l'usuari a través de la URL, 
     * mantenir la preferència a la sessió o utilitzar l'idioma del navegador per defecte.
     * També configura la localització per a les etiquetes JSTL i assegura la codificació UTF-8.
     */
    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpSession session = httpRequest.getSession();
 
        String langParam = request.getParameter("lang");
        Locale userLocale = null;
 
        if (langParam != null && !langParam.isEmpty()) {
            userLocale = Locale.forLanguageTag(langParam);
            session.setAttribute("currentLocale", userLocale);
            
        } else if (session.getAttribute("currentLocale") != null) {
            userLocale = (Locale) session.getAttribute("currentLocale");
            
        } else {
            userLocale = request.getLocale();
            session.setAttribute("currentLocale", userLocale);
        }
 
        Config.set(session, Config.FMT_LOCALE, userLocale);
 
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
 
        chain.doFilter(request, response);  
    }
}
