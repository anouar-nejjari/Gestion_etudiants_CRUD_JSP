CREATE DATABASE IF NOT EXISTS gestion_etudiants CHARACTER SET utf8mb4;
USE gestion_etudiants;
CREATE TABLE IF NOT EXISTS etudiants (id INT PRIMARY KEY AUTO_INCREMENT, nom VARCHAR(100) NOT NULL, prenom VARCHAR(100) NOT NULL, email VARCHAR(150) NOT NULL, filiere VARCHAR(100) NOT NULL);
INSERT INTO etudiants(nom,prenom,email,filiere) VALUES ('Alami','Yassine','yassine@example.com','Informatique'),('Alaoui','Sara','sara@example.com','Réseaux');
