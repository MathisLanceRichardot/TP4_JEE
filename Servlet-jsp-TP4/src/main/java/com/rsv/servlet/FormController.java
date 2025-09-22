package com.rsv.servlet;

import com.rsv.beans.Modele;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/FormController")
public class FormController extends  HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String sexe = request.getParameter("sexe");
        String codePostal = request.getParameter("codePostal");
        String transport[] = request.getParameterValues("transports");

        if (nom==null || nom.isEmpty() || prenom == null || prenom.isEmpty() || sexe == null || sexe.isEmpty() || codePostal == null || codePostal.isEmpty()) {
            request.setAttribute("error","Remplit tout les champs ");
            request.getRequestDispatcher("formulaire.jsp").forward(request, response);
            return;
        }
        Modele user = new Modele();
        user.setNom(nom);
        user.setPrenom(prenom);
        user.setSexe(sexe);
        user.setCodePostal(codePostal);
        user.setTransports(transport);

        HttpSession session = request.getSession();
        ArrayList<Modele> liste = (ArrayList<Modele>) session.getAttribute("users");
        if (liste == null){
            liste=new ArrayList<>();
        }
        liste.add(user);
        session.setAttribute("users", liste);

        request.setAttribute("utilisateur", user);
        request.getRequestDispatcher("resultat.jsp").forward(request, response);
    }
}
