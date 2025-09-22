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
    <title>Info Reservation</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Réservation réussie</h2>

<p>Type d'appartement : ${reservation.type}</p>
<p>Prix : ${reservation.prix}</p>
<p>Options :
    <c:forEach var="opt" items="${reservation.options}">
        ${opt}
    </c:forEach>
</p>

<a href="reservation.jsp">Nouvelle réservation</a>
</body>
</html>

