<%@ page import="dao.EtudiantDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        EtudiantDAO dao = new EtudiantDAO();
        dao.supprimer(id);

        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Suppression</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h1>Supprimer un étudiant</h1>

    <p>Voulez-vous vraiment supprimer cet étudiant ?</p>

    <form method="post">
        <button type="submit">Confirmer</button>
        <a href="index.jsp">Annuler</a>
    </form>

</div>

</body>
</html>