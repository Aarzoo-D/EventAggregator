package com.eventaggregator.dao;

import com.eventaggregator.model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {
    public String registerUser(User user) {
        // 1. Check if email already exists
        String checkQuery = "SELECT email FROM users WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement checkPs = conn.prepareStatement(checkQuery)) {
             
            checkPs.setString(1, user.getEmail());
            try (ResultSet rs = checkPs.executeQuery()) {
                if (rs.next()) {
                    System.out.println("Registration Validation Failed: Email " + user.getEmail() + " is already in use.");
                    return "Email is already registered. Please login or use another email.";
                }
            }
        } catch (SQLException e) {
            System.err.println("SQL error during email validation: " + e.getMessage());
            e.printStackTrace();
            return "Database validation error: " + e.getMessage();
        }

        // 2. Perform Insert
        String insertQuery = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement insertPs = conn.prepareStatement(insertQuery)) {

            insertPs.setString(1, user.getName());
            insertPs.setString(2, user.getEmail());
            insertPs.setString(3, user.getPassword());
            insertPs.setString(4, user.getRole());

            int rows = insertPs.executeUpdate();
            if (rows > 0) {
                System.out.println("Registration Sucessful for user: " + user.getEmail() + " as " + user.getRole());
                return "SUCCESS";
            }
        } catch (SQLException e) {
            System.err.println("SQL error during user insertion: " + e.getMessage());
            e.printStackTrace();
            return "Database error during registration: " + e.getMessage();
        }
        
        return "Registration failed due to an unknown error.";
    }

    public User authenticateUser(String email, String password) {
        String query = "SELECT * FROM users WHERE email = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("role"),
                        rs.getTimestamp("created_at"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public int getTotalStudents() {
        String query = "SELECT COUNT(*) FROM users WHERE role = 'student'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
             
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
