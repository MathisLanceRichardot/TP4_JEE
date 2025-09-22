package com.rsv.beans;

public class Modele {
    private String nom;
    private String prenom;
    private String sexe;
    private String codePostal;
    private String[] transports;

    public String getNom() {
        return nom;
    }
    public void setNom(String nom) {
        this.nom = nom;
    }
    public String getPrenom() {
        return prenom;
    }
    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }
    public String getSexe() {
        return sexe;
    }
    public void setSexe(String sexe) {
        this.sexe = sexe;
    }
    public String getCodePostal() {
        return codePostal;
    }
    public void setCodePostal(String codePostal) {
        this.codePostal = codePostal;
    }
    public String[] getTransports() {
        return transports;
    }
    public void setTransports(String[] transports) {
        this.transports = transports;
    }
}
