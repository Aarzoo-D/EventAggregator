package com.eventaggregator.dao;

import com.eventaggregator.model.Event;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {
    
    // Add event
    public boolean addEvent(Event event) {
        String query = "INSERT INTO events (title, category, date, description, time, location, eligibility, last_date, seats, mode, prize, created_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setString(1, event.getTitle());
            ps.setString(2, event.getCategory());
            ps.setDate(3, event.getDate());
            ps.setString(4, event.getDescription());
            ps.setTime(5, event.getTime());
            ps.setString(6, event.getLocation());
            ps.setString(7, event.getEligibility());
            ps.setDate(8, event.getLastDate());
            ps.setInt(9, event.getSeats());
            ps.setString(10, event.getMode());
            ps.setString(11, event.getPrize());
            ps.setInt(12, event.getCreatedBy());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Update event
    public boolean updateEvent(Event event) {
        String query = "UPDATE events SET title=?, category=?, date=?, description=?, time=?, location=?, eligibility=?, last_date=?, seats=?, mode=?, prize=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setString(1, event.getTitle());
            ps.setString(2, event.getCategory());
            ps.setDate(3, event.getDate());
            ps.setString(4, event.getDescription());
            ps.setTime(5, event.getTime());
            ps.setString(6, event.getLocation());
            ps.setString(7, event.getEligibility());
            ps.setDate(8, event.getLastDate());
            ps.setInt(9, event.getSeats());
            ps.setString(10, event.getMode());
            ps.setString(11, event.getPrize());
            ps.setInt(12, event.getId());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Get single event
    public Event getEventById(int id) {
        String query = "SELECT * FROM events WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return extractEvent(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Get all events for admin
    public List<Event> getAllEventsForAdmin() {
        List<Event> events = new ArrayList<>();
        String query = "SELECT e.*, " +
                       "(SELECT COUNT(*) FROM registrations r WHERE r.event_id = e.id) as total_registrations " +
                       "FROM events e ORDER BY e.date ASC";
                       
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
             
            while (rs.next()) {
                Event event = extractEvent(rs);
                event.setTotalRegistrations(rs.getInt("total_registrations"));
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    // Get all events
    public List<Event> getAllEvents(int userId) {
        List<Event> events = new ArrayList<>();
        String query = "SELECT e.*, " +
                       "(SELECT COUNT(*) FROM bookmarks b WHERE b.event_id = e.id AND b.user_id = ?) as is_bookmarked, " +
                       "(SELECT COUNT(*) FROM registrations r WHERE r.event_id = e.id AND r.user_id = ?) as is_registered " +
                       "FROM events e ORDER BY e.date ASC";
                       
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Event event = extractEvent(rs);
                event.setBookmarked(rs.getInt("is_bookmarked") > 0);
                event.setRegistered(rs.getInt("is_registered") > 0);
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }
    
    // Get Bookmarked events
    public List<Event> getBookmarkedEvents(int userId) {
        List<Event> events = new ArrayList<>();
        String query = "SELECT e.*, 1 as is_bookmarked, " +
                       "(SELECT COUNT(*) FROM registrations r WHERE r.event_id = e.id AND r.user_id = ?) as is_registered " +
                       "FROM events e " +
                       "JOIN bookmarks b ON e.id = b.event_id " +
                       "WHERE b.user_id = ? ORDER BY e.date ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Event event = extractEvent(rs);
                event.setBookmarked(true);
                event.setRegistered(rs.getInt("is_registered") > 0);
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    // Delete Event
    public boolean deleteEvent(int eventId) {
        String query = "DELETE FROM events WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, eventId);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get Available Events (Not Registered)
    public List<Event> getAvailableEvents(int userId) {
        List<Event> events = new ArrayList<>();
        String query = "SELECT e.*, " +
                       "(SELECT COUNT(*) FROM bookmarks b WHERE b.event_id = e.id AND b.user_id = ?) as is_bookmarked " +
                       "FROM events e " +
                       "WHERE e.id NOT IN (SELECT event_id FROM registrations WHERE user_id = ?) " +
                       "ORDER BY e.date ASC";
                       
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Event event = extractEvent(rs);
                event.setBookmarked(rs.getInt("is_bookmarked") > 0);
                event.setRegistered(false);
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    // Get Registered Events
    public List<Event> getRegisteredEventsForStudent(int userId) {
        List<Event> events = new ArrayList<>();
        String query = "SELECT e.*, " +
                       "(SELECT COUNT(*) FROM bookmarks b WHERE b.event_id = e.id AND b.user_id = ?) as is_bookmarked " +
                       "FROM events e " +
                       "JOIN registrations r ON e.id = r.event_id " +
                       "WHERE r.user_id = ? ORDER BY r.created_at DESC";
                       
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
             
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Event event = extractEvent(rs);
                event.setBookmarked(rs.getInt("is_bookmarked") > 0);
                event.setRegistered(true);
                events.add(event);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return events;
    }

    private Event extractEvent(ResultSet rs) throws SQLException {
        Event event = new Event();
        event.setId(rs.getInt("id"));
        event.setTitle(rs.getString("title"));
        event.setCategory(rs.getString("category"));
        event.setDate(rs.getDate("date"));
        event.setDescription(rs.getString("description"));
        // Advanced Fields setup
        event.setTime(rs.getTime("time"));
        event.setLocation(rs.getString("location"));
        event.setEligibility(rs.getString("eligibility"));
        event.setLastDate(rs.getDate("last_date"));
        event.setSeats(rs.getInt("seats"));
        event.setMode(rs.getString("mode"));
        event.setPrize(rs.getString("prize"));
        // Standard fields continued
        event.setCreatedBy(rs.getInt("created_by"));
        event.setCreatedAt(rs.getTimestamp("created_at"));
        return event;
    }
}
