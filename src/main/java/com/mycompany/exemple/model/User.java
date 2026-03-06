/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.exemple.model;

/**
 *
 * @author javit
 */
public class User {
        
    String nomusuari;
    String nom;
    String password;
    boolean type;

    public User(String nomusuari, String nom, String password, boolean type) {
        this.nomusuari = nomusuari;
        this.nom = nom;
        this.password = password;
        this.type = type;
    }

    public User(String nomusuari, String nom, boolean type) {
        this.nomusuari = nomusuari;
        this.nom = nom;
        this.type = type;
    }

    public User(String nomusuari) {
        this.nomusuari = nomusuari;
    }
    
    
    

    public String getNomusuari() {
        return nomusuari;
    }

    public String getNom() {
        return nom;
    }

    public String getPassword() {
        return password;
    }

    public boolean isType() {
        return type;
    }

    public void setNomusuari(String nomusuari) {
        this.nomusuari = nomusuari;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setType(boolean type) {
        this.type = type;
    }
    
    
}
