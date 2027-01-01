# Gestion étudiants JSP sans Servlet
1. Importer database.sql dans MySQL (attention : relancer le script ajoute à nouveau les exemples).
2. Modifier utilisateur et mot de passe dans src/main/java/util/DBConnection.java.
3. Java 11, Maven, Tomcat 10.1 : `mvn clean package`.
4. Copier target/GestionEtudiants.war dans webapps de Tomcat puis démarrer Tomcat.
5. Ouvrir http://localhost:8080/GestionEtudiants/.
Projet pédagogique : CRUD via JSP et DAO JDBC. Pour production ajouter validation serveur et protection CSRF.
