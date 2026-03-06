/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.exemple.model;

/**
 *
 * @author javit
 */
public class RankingRecord {
    private String nom;
    private String nomUsuari;
    private int total;

    public RankingRecord(String nom, String nomUsuari, int total) {
        this.nom = nom;
        this.nomUsuari = nomUsuari;
        this.total = total;
    }

    public String getNom() { 
        return nom; 
    }
    public String getNomUsuari() { 
        return nomUsuari; 
    }
    public int getTotal() { 
        return total; 
    }
}
