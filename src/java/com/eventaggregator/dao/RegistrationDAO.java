package com.eventaggregator.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class RegistrationDAO {
    public boolean toggleRegistration(int userId, int eventId) {
        String checkQuery = "SELECT id FROM registrations WHERE user_id = ? AND event_id = ?";
        String insertQuery = "INSERT INTO registrations (user_id, event_id) VALUES (?, ?)";
        String deleteQuery = "DELETE FROM registrations WHERE user_id = ? AND event_id = ?";
        
        try (Connection conn = DBConnection.getConnection()) {
            boolean exists = false;
            try (PreparedStatement checkStmt = conn.prepareStatement(checkQuery)) {
                checkStmt.setInt(1, userId);
                checkStmt.setInt(2, eventId);
                ResultSet rs = checkStmt.executeQuery();
                exists = rs.next();
            }
            
            if (exists) {
                try (PreparedStatement deleteStmt = conn.prepareStatement(deleteQuery)) {
                    deleteStmt.setInt(1, userId);
                    deleteStmt.setInt(2, eventId);
                    deleteStmt.executeUpdate();
                    return false; // Unregistered
                }
            } else {
                try (PreparedStatement insertStmt = conn.prepareStatement(insertQuery)) {
                    insertStmt.setInt(1, userId);
                    insertStmt.setInt(2, eventId);
                    insertStmt.executeUpdate();
                    return true; // Registered
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public String registerStudent(com.eventaggregator.model.Registration reg) {
        String checkQuery = "SELECT id FROM registrations WHERE user_id = ? AND event_id = ?";
        String insertQuery = "INSERT INTO registrations (user_id, event_id, college_name, branch, year, phone, skills, message, resume_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection()) {
            // Check if already registered
            try (PreparedStatement checkStmt = conn.prepareStatement(checkQuery)) {
                checkStmt.setInt(1, reg.getUserId());
                checkStmt.setInt(2, reg.getEventId());
                ResultSet rs = checkStmt.executeQuery();
                if (rs.next()) {
                    return "DUPLICATE"; // Already registered
                }
            }
            
            try (PreparedStatement ps = conn.prepareStatement(insertQuery)) {
                ps.setInt(1, reg.getUserId());
                ps.setInt(2, reg.getEventId());
                ps.setString(3, reg.getCollegeName());
                ps.setString(4, reg.getBranch());
                ps.setString(5, reg.getYear());
                ps.setString(6, reg.getPhone());
                ps.setString(7, reg.getSkills());
                ps.setString(8, reg.getMessage());
                ps.setString(9, reg.getResumePath());
                
                
                if(ps.executeUpdate() > 0) {
                    return "SUCCESS";
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return "ERROR: " + e.getMessage();
        }
        return "ERROR: Unknown";
    }
    
    public java.util.List<com.eventaggregator.model.Registration> getDetailedRegistrations(int eventId) {
        java.util.List<com.eventaggregator.model.Registration> list = new java.util.ArrayList<>();
        String query = "SELECT r.*, u.name as user_name, u.email as user_email FROM registrations r JOIN users u ON r.user_id = u.id WHERE r.event_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, eventId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                com.eventaggregator.model.Registration r = new com.eventaggregator.model.Registration();
                r.setId(rs.getInt("id"));
                r.setUserId(rs.getInt("user_id"));
                r.setEventId(rs.getInt("event_id"));
                r.setCollegeName(rs.getString("college_name"));
                r.setBranch(rs.getString("branch"));
                r.setYear(rs.getString("year"));
                r.setPhone(rs.getString("phone"));
                r.setSkills(rs.getString("skills"));
                r.setMessage(rs.getString("message"));
                r.setResumePath(rs.getString("resume_path"));
                r.setStatus(rs.getString("status"));
                r.setRegistrationDate(rs.getTimestamp("created_at"));
                
                r.setUserName(rs.getString("user_name"));
                r.setUserEmail(rs.getString("user_email"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
