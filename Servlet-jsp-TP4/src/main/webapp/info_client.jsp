<%--
  Created by IntelliJ IDEA.
  User: Cytech
  Date: 22/09/2025
  Time: 13:33
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Info Client</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Inscription avec succès</h2>

<p>Nom : ${client.nom}</p>
<p>Prénom : ${client.prenom}</p>
<p>Téléphone : ${client.telephone}</p>
<p>Email : ${client.mail}</p>

<a href="reservation.jsp">Faire une réservation</a>
</body>
</html>
