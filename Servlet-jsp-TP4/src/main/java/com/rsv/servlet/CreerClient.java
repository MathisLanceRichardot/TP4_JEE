package com.rsv.servlet;

import com.rsv.beans.Client;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
@WebServlet("/CreerClient")
public class CreerClient extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String telephone = request.getParameter("telephone");
        String mail = request.getParameter("mail");
        if (nom==null || nom.isEmpty() || prenom == null || prenom.isEmpty() || telephone == null || telephone.isEmpty() || mail == null || mail.isEmpty()) {
            request.setAttribute("error","Remplit tout les champs ");
            request.getRequestDispatcher("inscription.jsp").forward(request, response);
            return;
        }

        Client client = new Client();
        client.setNom(nom);
        client.setPrenom(prenom);
        client.setTelephone(telephone);
        client.setMail(mail);
        request.getSession().setAttribute("client", client);
        request.getRequestDispatcher("info_client.jsp").forward(request, response);
    }
}
