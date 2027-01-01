package dao;
import model.Etudiant;
import util.DBConnection;
import java.sql.*;
import java.util.*;
public class EtudiantDAO {
 private Etudiant lire(ResultSet r) throws SQLException {
  return new Etudiant(r.getInt("id"),r.getString("nom"),r.getString("prenom"),r.getString("email"),r.getString("filiere"));
 }
 public List<Etudiant> getAll() throws SQLException {
  List<Etudiant> liste=new ArrayList<>();
  try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement("SELECT * FROM etudiants ORDER BY id"); ResultSet r=p.executeQuery()){
   while(r.next()) liste.add(lire(r));
  } return liste;
 }
 public Etudiant getById(int id) throws SQLException {
  try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement("SELECT * FROM etudiants WHERE id=?")){
   p.setInt(1,id); try(ResultSet r=p.executeQuery()){return r.next()?lire(r):null;}
  }
 }
 public void ajouter(Etudiant e) throws SQLException {
  try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement("INSERT INTO etudiants(nom,prenom,email,filiere) VALUES(?,?,?,?)")){
   remplir(p,e); p.executeUpdate();
  }
 }
 private void remplir(PreparedStatement p,Etudiant e) throws SQLException {
  p.setString(1,e.getNom());p.setString(2,e.getPrenom());p.setString(3,e.getEmail());p.setString(4,e.getFiliere());
 }
 public void modifier(Etudiant e) throws SQLException {
  try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement("UPDATE etudiants SET nom=?,prenom=?,email=?,filiere=? WHERE id=?")){
   remplir(p,e);p.setInt(5,e.getId());p.executeUpdate();
  }
 }
 public void supprimer(int id) throws SQLException {
  try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement("DELETE FROM etudiants WHERE id=?")){p.setInt(1,id);p.executeUpdate();}
 }
}
