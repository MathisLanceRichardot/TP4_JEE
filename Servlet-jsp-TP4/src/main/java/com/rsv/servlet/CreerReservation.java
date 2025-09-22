package com.rsv.servlet;

import com.rsv.beans.Reservation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/CreerReservation")
public class CreerReservation extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String telephone = request.getParameter("telephone");
        String mail = request.getParameter("mail");
        String type  = request.getParameter("type");
        String prix = request.getParameter("prix");
        String[] options = request.getParameterValues("options");

        if (nom==null || nom.isEmpty() || prenom == null || prenom.isEmpty() || telephone == null || telephone.isEmpty() || mail == null || mail.isEmpty() || type == null || type.isEmpty() || prix == null || prix.isEmpty()) {
            request.setAttribute("error","Remplit tout les champs ");
            request.getRequestDispatcher("reservation.jsp").forward(request, response);
            return;
        }
        Reservation reservation = new Reservation();
        reservation.setType(type);
        reservation.setPrix(prix);
        reservation.setOptions(options);

        request.setAttribute("reservation", reservation);
        request.getRequestDispatcher("info_reservation.jsp").forward(request, response);
    }

}
