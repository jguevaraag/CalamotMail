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
public class Log {
        
    int idlog;
    User user;
    String type;
    LocalDateTime data_event;

    public Log(int idlog, User user, String type, LocalDateTime data_event) {
        this.idlog = idlog;
        this.user = user;
        this.type = type;
        this.data_event = data_event;
    }

    public Log(User user, String type, LocalDateTime data_event) {
        this.user = user;
        this.type = type;
        this.data_event = data_event;
    }
    
    

    public int getIdlog() {
        return idlog;
    }

    public User getUser() {
        return user;
    }

    public String getType() {
        return type;
    }

    public LocalDateTime getData_event() {
        return data_event;
    }

    public void setIdlog(int idlog) {
        this.idlog = idlog;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public void setType(String type) {
        this.type = type;
    }

    public void setData_event(LocalDateTime data_event) {
        this.data_event = data_event;
    }
    
}
