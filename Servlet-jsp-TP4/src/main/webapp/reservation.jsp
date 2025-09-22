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
    <title>Reservation</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Formulaire de réservation</h2>

<c:if test="${not empty error}">
    <p style="color: red">${error}</p>
</c:if>

<form action="CreerReservation" method="post">
    Nom : <input type="text" name="nom"><br>
    Prénom : <input type="text" name="prenom"><br>
    Téléphone : <input type="text" name="telephone"><br>
    Email : <input type="text" name="mail"><br>
    <label for="type">Type appartement :</label>
    <select name="type" id="type" required>
        <option value="">-- Sélectionnez --</option>
        <option value="T1">T1</option>
        <option value="T2">T2</option>
        <option value="T3">T3</option>
    </select>
    <br>
    Prix : <input type="text" name="prix">€<br>
    <div class="form-group">
        <label>Options :</label>
        <div class="checkbox-options">
            <label>
                <input type="checkbox" name="options" value="Proche de la mer"> Proche de la mer
            </label>
            <label>
                <input type="checkbox" name="options" value="Piscine"> Piscine
            </label>
            <label>
                <input type="checkbox" name="options" value="Jardin"> Jardin
            </label>
        </div>
    </div>

    <input type="submit" value="Réserver">
</form>
</body>
</html>

