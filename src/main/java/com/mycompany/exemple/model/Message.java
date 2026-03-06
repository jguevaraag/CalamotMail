/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.exemple.model;

import java.time.LocalDateTime;

/**
 *
 * @author javit
 */
public class Message {
        
    int idmessage;
    User emisor;
    User receptor;
    String subject;
    String content;
    LocalDateTime data_sent;
    boolean is_read;

    public Message(int idmessage, User emisor, User receptor, String subject, String content, LocalDateTime data_sent, boolean is_read) {
        this.idmessage = idmessage;
        this.emisor = emisor;
        this.receptor = receptor;
        this.subject = subject;
        this.content = content;
        this.data_sent = data_sent;
        this.is_read = is_read;
    }

    public Message(User emisor, User receptor, String subject, String content, LocalDateTime data_sent, boolean is_read) {
        this.emisor = emisor;
        this.receptor = receptor;
        this.subject = subject;
        this.content = content;
        this.data_sent = data_sent;
        this.is_read = is_read;
    }
    
    

    public int getIdmessage() {
        return idmessage;
    }

    public User getEmisor() {
        return emisor;
    }

    public User getReceptor() {
        return receptor;
    }

    public String getSubject() {
        return subject;
    }

    public String getContent() {
        return content;
    }

    public LocalDateTime getData_sent() {
        return data_sent;
    }

    public boolean isIs_read() {
        return is_read;
    }

    public void setIdmessage(int idmessage) {
        this.idmessage = idmessage;
    }

    public void setEmisor(User emisor) {
        this.emisor = emisor;
    }

    public void setReceptor(User receptor) {
        this.receptor = receptor;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public void setData_sent(LocalDateTime data_sent) {
        this.data_sent = data_sent;
    }

    public void setIs_read(boolean is_read) {
        this.is_read = is_read;
    }
    
    
}
