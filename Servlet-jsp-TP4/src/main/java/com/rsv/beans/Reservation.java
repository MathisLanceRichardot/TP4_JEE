package com.rsv.beans;

public class Reservation {
    private String type;
    private String prix;
    private String [] options;

    public String getType() {
        return type;
    }
    public void setType(String type) {
        this.type = type;
    }
    public String getPrix() {
        return prix;
    }
    public void setPrix(String prix) {
        this.prix = prix;
    }
    public String[] getOptions() {
        return options;
    }
    public void setOptions(String[] options) {
        this.options = options;
    }
}
