/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.exemple.dao;

import com.mycompany.exemple.exceptions.MailException;
import com.mycompany.exemple.model.Log;
import com.mycompany.exemple.model.Message;
import com.mycompany.exemple.model.RankingRecord;
import com.mycompany.exemple.model.User;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author javit
 */
public class MailDAO {

    private static MailDAO instance;

    private MailDAO() {

    }

    public static MailDAO getInstance() {
        if (instance == null) {
            instance = new MailDAO();
        }
        return instance;
    }

    /**
     * Inserta un nuevo usuario en la base de datos.
     * Lanza una MailException si el nombre de usuario ya está registrado.
     */
    public void insertUser(User u) throws SQLException, ClassNotFoundException, MailException {
        if (existUser(u.getNomusuari())) {
            throw new MailException("err.user.duplicate");
        }

        Connection c = null;
        try {
            c = conectar();
            String query = "INSERT INTO `user` (nom_usuari, nom, pass, type) VALUES (?, ?, ?, ?)";

            try (PreparedStatement ps = c.prepareStatement(query)) {
                ps.setString(1, u.getNomusuari());
                ps.setString(2, u.getNom());
                ps.setString(3, u.getPassword());
                ps.setBoolean(4, u.isType());
                ps.executeUpdate();
            }
        } finally {
            if (c != null) {
                desconectar(c);
            }
        }
    }

    /**
     * Comprueba si un nombre de usuario ya existe en el sistema.
     */
    public boolean existUser(String Nomusuari) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        boolean existe;
        String query = "SELECT nom_usuari FROM user WHERE nom_usuari = ?";
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, Nomusuari);
            try (ResultSet rs = ps.executeQuery()) {
                existe = rs.next();
            }
        }
        desconectar(c);
        return existe;
    }
    
    /**
     * Recupera un objeto User completo a partir de su nombre de usuario.
     * Utilizado principalmente para el proceso de autenticación.
     */
    public User getUserByUsername(String username) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        User user = null;
        
        String query = "SELECT nom_usuari, nom, pass, type FROM user WHERE nom_usuari = ?";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    user = new User(
                        rs.getString("nom_usuari"),
                        rs.getString("nom"),
                        rs.getString("pass"),
                        rs.getInt("type") == 1
                    );
                }
            }
        }
        desconectar(c);
        return user; 
    }

    /**
     * Registra un evento de actividad (log) en el sistema.
     */
    public void insertLog(Log log) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        String query = "INSERT INTO log (user, type, date_event) VALUES (?, ?, ?)";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, log.getUser().getNomusuari());
            ps.setString(2, log.getType()); 
            ps.setTimestamp(3, java.sql.Timestamp.valueOf(log.getData_event())); 
            ps.executeUpdate();
        }
        desconectar(c);
    }
    
    /**
     * Obtiene la fecha y hora del último inicio de sesión de un usuario específico.
     */
    public java.util.Date getLastLoginDate(String username) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        java.util.Date lastDate = null;
        String query = "SELECT date_event FROM log WHERE user = ? AND type = 'I' ORDER BY date_event DESC LIMIT 1";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    lastDate = new java.util.Date(rs.getTimestamp("date_event").getTime());
                }
            }
        }
        desconectar(c);
        return lastDate;
    }

    /**
     * Recupera una lista con todos los usuarios registrados en el sistema,
     * ordenados alfabéticamente por su nombre.
     */
    public List<User> getAllUsers() throws SQLException, ClassNotFoundException {
        List<User> users = new ArrayList<>();
        Connection c = conectar();
        
        String query = "SELECT nom_usuari, nom, type FROM user ORDER BY nom ASC";
        
        try (PreparedStatement ps = c.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
             
            while (rs.next()) {
                users.add(new User(
                    rs.getString("nom_usuari"),
                    rs.getString("nom"),
                    rs.getBoolean("type") 
                ));
            }
        }
        desconectar(c);
        return users;
    }

    /**
     * Almacena un nuevo mensaje en la base de datos.
     */
    public void insertMessage(Message m) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        
        String query = "INSERT INTO message (emisor, receptor, subject, content, date_sent, is_read) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, m.getEmisor().getNomusuari());  
            ps.setString(2, m.getReceptor().getNomusuari());
            ps.setString(3, m.getSubject());         
            ps.setString(4, m.getContent());            
            ps.setTimestamp(5, java.sql.Timestamp.valueOf(m.getData_sent())); 
            ps.setBoolean(6, m.isIs_read());
            ps.executeUpdate();
        }
        desconectar(c);
    }

    /**
     * Obtiene la información básica de un usuario receptor dado su nombre de usuario.
     */
    public User getReceptorByNomUsuari(String nomUsuari) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        User receptor = null;
        
        String query = "SELECT nom_usuari, nom, type FROM user WHERE nom_usuari = ?";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, nomUsuari);
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    receptor = new User(
                        rs.getString("nom_usuari"),
                        rs.getString("nom"), 
                        rs.getBoolean("type") 
                    );
                }
            }
        }
        desconectar(c);
        return receptor; 
    }

    /**
     * Devuelve una lista de mensajes recibidos por un usuario, ordenados desde 
     * el más reciente al más antiguo.
     */
    public List<Message> getMessagesByReceiver(String receiverUsername) throws SQLException, ClassNotFoundException {
        List<Message> messages = new ArrayList<>();
        Connection c = conectar();
        
        String query = "SELECT idmessage, emisor, receptor, subject, content, date_sent, is_read " +
                       "FROM message WHERE receptor = ? ORDER BY date_sent DESC";
                       
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, receiverUsername);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    messages.add(new Message(
                        rs.getInt("idmessage"),
                        new User(rs.getString("emisor")), 
                        new User(rs.getString("receptor")),
                        rs.getString("subject"),
                        rs.getString("content"),
                        rs.getTimestamp("date_sent").toLocalDateTime(), 
                        rs.getBoolean("is_read")
                    ));
                }
            }
        }
        desconectar(c);
        return messages;
    }

    /**
     * Recupera un mensaje específico por su identificador único.
     */
    public Message getMessageById(int id) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        Message msg = null;
        
        String query = "SELECT idmessage, emisor, receptor, subject, content, date_sent, is_read FROM message WHERE idmessage = ?";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    User emisorObj = new User(rs.getString("emisor"), "", false);
                    User receptorObj = new User(rs.getString("receptor"), "", false); 
                    
                    msg = new Message(
                        rs.getInt("idmessage"),
                        emisorObj,
                        receptorObj,
                        rs.getString("subject"),
                        rs.getString("content"),
                        rs.getTimestamp("date_sent").toLocalDateTime(),
                        rs.getBoolean("is_read")
                    );
                }
            }
        }
        desconectar(c);
        return msg;
    }

    /**
     * Actualiza el estado de un mensaje marcándolo como leído.
     */
    public void markMessageAsRead(int id) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        String query = "UPDATE message SET is_read = true WHERE idmessage = ?";
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
        desconectar(c);
    }

    /**
     * Elimina un mensaje del sistema, verificando que pertenece al usuario receptor.
     */
    public void deleteMessage(int id, String receiverUsername) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        String query = "DELETE FROM message WHERE idmessage = ? AND receptor = ?";
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setInt(1, id);
            ps.setString(2, receiverUsername);
            ps.executeUpdate();
        }
        desconectar(c);
    }

    /**
     * Devuelve una lista de los mensajes enviados por un usuario concreto,
     * ordenados cronológicamente de forma descendente.
     */
    public List<Message> getMessagesBySender(String senderUsername) throws SQLException, ClassNotFoundException {
        List<Message> messages = new ArrayList<>();
        Connection c = conectar();
        
        String query = "SELECT idmessage, emisor, receptor, subject, content, date_sent, is_read " +
                       "FROM message WHERE emisor = ? ORDER BY date_sent DESC";
                       
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, senderUsername);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    User emisorObj = new User(rs.getString("emisor"), "", false);
                    User receptorObj = new User(rs.getString("receptor"), "", false); 

                    messages.add(new Message(
                        rs.getInt("idmessage"),
                        emisorObj,
                        receptorObj,
                        rs.getString("subject"),
                        rs.getString("content"),
                        rs.getTimestamp("date_sent").toLocalDateTime(), 
                        rs.getBoolean("is_read")
                    ));
                }
            }
        }
        desconectar(c);
        return messages;
    }

    /**
     * Elimina un usuario y todas sus dependencias asociadas (logs y mensajes) de manera transaccional.
     */
    public void deleteUser(String nomUsuari) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        try {
            c.setAutoCommit(false); 

            try (PreparedStatement ps = c.prepareStatement("DELETE FROM log WHERE user = ?")) {
                ps.setString(1, nomUsuari);
                ps.executeUpdate();
            }
            
            try (PreparedStatement ps = c.prepareStatement("DELETE FROM message WHERE emisor = ? OR receptor = ?")) {
                ps.setString(1, nomUsuari);
                ps.setString(2, nomUsuari);
                ps.executeUpdate();
            }

            try (PreparedStatement ps = c.prepareStatement("DELETE FROM user WHERE nom_usuari = ?")) {
                ps.setString(1, nomUsuari);
                ps.executeUpdate();
            }
            
            c.commit(); 
            
        } catch (SQLException e) {
            c.rollback(); 
            throw e;
        } finally {
            c.setAutoCommit(true);
            desconectar(c);
        }
    }

    /**
     * Actualiza los datos de un usuario en el sistema. Permite modificar opcionalmente la contraseña.
     */
    public void updateUser(User u, boolean updatePassword) throws SQLException, ClassNotFoundException {
        Connection c = conectar();
        String query;
        
        if (updatePassword) {
            query = "UPDATE user SET nom = ?, type = ?, pass = ? WHERE nom_usuari = ?";
        } else {
            query = "UPDATE user SET nom = ?, type = ? WHERE nom_usuari = ?";
        }
        
        try (PreparedStatement ps = c.prepareStatement(query)) {
            ps.setString(1, u.getNom());
            ps.setBoolean(2, u.isType());
            
            if (updatePassword) {
                ps.setString(3, u.getPassword());
                ps.setString(4, u.getNomusuari());
            } else {
                ps.setString(3, u.getNomusuari());
            }
            
            ps.executeUpdate();
        }
        desconectar(c);
    }

    /**
     * Obtiene el ranking de los 10 usuarios que más correos han enviado (Top Senders).
     */
    public List<RankingRecord> getTop10Senders() throws SQLException, ClassNotFoundException {
        List<RankingRecord> ranking = new ArrayList<>();
        Connection c = conectar();
        
        String query = "SELECT u.nom, u.nom_usuari, COUNT(*) AS total " +
                       "FROM user u " +
                       "JOIN log l ON u.nom_usuari = l.user " + 
                       "WHERE l.type = 'C' " + 
                       "GROUP BY u.nom_usuari, u.nom " +
                       "ORDER BY total DESC " +
                       "LIMIT 10";
                       
        try (PreparedStatement ps = c.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ranking.add(new RankingRecord(
                    rs.getString("nom"),
                    rs.getString("nom_usuari"),
                    rs.getInt("total")
                ));
            }
        }
        desconectar(c);
        return ranking;
    }


    private Connection conectar() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/calamotmail";
        String user = "root";
        String pass = "";
        Connection c = DriverManager.getConnection(url, user, pass);
        return c;
    }

    private void desconectar(Connection c) throws SQLException {
        c.close();
    }
}
