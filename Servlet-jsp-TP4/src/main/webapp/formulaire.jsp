<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Formulaire</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Formulaire Utilisateur</h2>

<form action="FormController" method="post">
    Nom: <input type="text" name="nom"><br>
    Prénom: <input type="text" name="prenom"><br>
    <label for="sexe">Sexe :</label>
    <select name="sexe" id="sexe">
        <option value="">---</option>
        <option value="Homme">Homme</option>
        <option value="Femme">Femme</option>
        <option value="Autre">Autre</option>
    </select>
    <br>
    Code Postal: <input type="text" name="codePostal"><br>
    <div class="form-group">
        <label>Transports :</label>
        <div class="checkbox-group">
            <label>
                <input type="checkbox" name="transports" value="Bus"> Bus
            </label>
            <label>
                <input type="checkbox" name="transports" value="Train"> Train
            </label>
            <label>
                <input type="checkbox" name="transports" value="Voiture"> Voiture
            </label>
        </div>
    </div>

    <input type="submit" value="Envoyer" class="btn-submit">
</form>


</body>
</html>
