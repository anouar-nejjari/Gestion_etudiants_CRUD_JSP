<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Etudiant" %>
<%@ page import="dao.EtudiantDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    int id = Integer.parseInt(request.getParameter("id"));

    EtudiantDAO dao = new EtudiantDAO();
    Etudiant e = dao.getById(id);

    if (e == null) {
        response.sendError(404, "Etudiant introuvable");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        e.setNom(request.getParameter("nom"));
        e.setPrenom(request.getParameter("prenom"));
        e.setEmail(request.getParameter("email"));
        e.setFiliere(request.getParameter("filiere"));

        dao.modifier(e);

        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier étudiant</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h1>Modifier un étudiant</h1>

    <form method="post">

        <label>Nom</label>
        <input type="text" name="nom"
               value="<%= e.getNom() %>" required>

        <label>Prénom</label>
        <input type="text" name="prenom"
               value="<%= e.getPrenom() %>" required>

        <label>Email</label>
        <input type="email" name="email"
               value="<%= e.getEmail() %>" required>

        <label>Filière</label>
        <input type="text" name="filiere"
               value="<%= e.getFiliere() %>" required>

        <button type="submit">Modifier</button>

        <a href="index.jsp">Retour</a>

    </form>

</div>

</body>
</html>