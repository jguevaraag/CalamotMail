/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.exemple.model;

/**
 *
 * @author javit
 */
public class AnswerTo {
    private String status;  
    private String message;
    
    public AnswerTo(String status, String message) {
        this.status = status;
        this.message = message;
    }

    public String getStatus() {
        return status; 
    }
    public void setStatus(String status) { 
        this.status = status; 
    }

    public String getMessage() { 
        return message; 
    }
    public void setMessage(String message) { 
        this.message = message; 
    }
}
