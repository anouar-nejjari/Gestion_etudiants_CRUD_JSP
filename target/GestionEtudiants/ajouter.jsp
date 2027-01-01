<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Etudiant" %>
<%@ page import="dao.EtudiantDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        Etudiant e = new Etudiant();

        e.setNom(request.getParameter("nom"));
        e.setPrenom(request.getParameter("prenom"));
        e.setEmail(request.getParameter("email"));
        e.setFiliere(request.getParameter("filiere"));

        EtudiantDAO dao = new EtudiantDAO();
        dao.ajouter(e);

        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter un étudiant</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h1>Ajouter un étudiant</h1>

    <form method="post">

        <label>Nom</label>
        <input type="text" name="nom" required>

        <label>Prénom</label>
        <input type="text" name="prenom" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Filière</label>
        <input type="text" name="filiere" required>

        <button type="submit">Enregistrer</button>

        <a href="index.jsp">Retour</a>

    </form>

</div>

</body>
</html>