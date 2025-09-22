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
    <title>Inscription</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Formulaire d'inscription</h2>

<c:if test="${not empty error}">
    <p style="color: red">${error}</p>
</c:if>

<form action="CreerClient" method="post">
    Nom : <input type="text" name="nom"><br>
    Prénom : <input type="text" name="prenom"><br>
    Téléphone : <input type="text" name="telephone"><br>
    Email : <input type="text" name="mail"><br>
    <input type="submit" value="S'inscrire">
</form>
</body>
</html>

