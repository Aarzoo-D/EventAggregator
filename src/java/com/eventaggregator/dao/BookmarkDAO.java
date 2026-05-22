package com.eventaggregator.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BookmarkDAO {
    public boolean toggleBookmark(int userId, int eventId) {
        String checkQuery = "SELECT id FROM bookmarks WHERE user_id = ? AND event_id = ?";
        String insertQuery = "INSERT INTO bookmarks (user_id, event_id) VALUES (?, ?)";
        String deleteQuery = "DELETE FROM bookmarks WHERE user_id = ? AND event_id = ?";
        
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
                    return false; // Removed bookmark
                }
            } else {
                try (PreparedStatement insertStmt = conn.prepareStatement(insertQuery)) {
                    insertStmt.setInt(1, userId);
                    insertStmt.setInt(2, eventId);
                    insertStmt.executeUpdate();
                    return true; // Added bookmark
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
