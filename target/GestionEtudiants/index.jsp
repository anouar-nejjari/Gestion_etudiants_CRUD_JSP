<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.EtudiantDAO" %>
<%@ page import="model.Etudiant" %>
<%@ page import="java.util.List" %>

<%
    EtudiantDAO dao = new EtudiantDAO();
    List<Etudiant> liste = dao.getAll();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des étudiants</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h1>Gestion des étudiants</h1>

    <a class="btn" href="ajouter.jsp">
        + Ajouter un étudiant
    </a>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Prénom</th>
            <th>Email</th>
            <th>Filière</th>
            <th>Actions</th>
        </tr>
        </thead>

        <tbody>

        <% for (Etudiant e : liste) { %>

        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getNom() %></td>
            <td><%= e.getPrenom() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= e.getFiliere() %></td>

            <td>
                <a class="edit"
                   href="modifier.jsp?id=<%= e.getId() %>">
                    Modifier
                </a>

                <a class="delete"
                   href="supprimer.jsp?id=<%= e.getId() %>">
                    Supprimer
                </a>
            </td>
        </tr>

        <% } %>

        </tbody>
    </table>

</div>

</body>
</html>