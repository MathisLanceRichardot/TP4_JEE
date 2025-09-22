
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Résultat</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Informations utilisateur :</h2>

<table>
    <tr><td>Nom</td><td>${utilisateur.nom}</td></tr>
    <tr><td>Prénom</td><td>${utilisateur.prenom}</td></tr>
    <tr><td>Sexe</td><td>${utilisateur.sexe}</td></tr>
    <tr><td>Code Postal</td><td>${utilisateur.codePostal}</td></tr>
    <tr>
        <td>Transports</td>
        <td>
            <c:forEach var="t" items="${utilisateur.transports}">
                ${t}<br/>
            </c:forEach>
        </td>
    </tr>
</table>

<p>Vos identifiants ont bien été enregistrés</p>

</body>
</html>

