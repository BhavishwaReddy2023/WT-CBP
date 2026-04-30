package com.campusevent.dao;

import com.campusevent.models.Event;
import com.campusevent.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {

    // Create a new event
    public boolean createEvent(String title, String description, String date, int createdBy) {
        String sql = "INSERT INTO events (title, description, date, created_by) VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, title);
            pstmt.setString(2, description);
            pstmt.setString(3, date);
            pstmt.setInt(4, createdBy);

            int rowsInserted = pstmt.executeUpdate();
            return rowsInserted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all events
    public List<Event> getAllEvents() {
        String sql = "SELECT event_id, title, description, date, created_by FROM events ORDER BY date DESC";
        List<Event> events = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                int eventId = rs.getInt("event_id");
                String title = rs.getString("title");
                String description = rs.getString("description");
                String date = rs.getString("date");
                int createdBy = rs.getInt("created_by");

                events.add(new Event(eventId, title, description, date, createdBy));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return events;
    }

    // Get event by ID
    public Event getEventById(int eventId) {
        String sql = "SELECT event_id, title, description, date, created_by FROM events WHERE event_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, eventId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                String title = rs.getString("title");
                String description = rs.getString("description");
                String date = rs.getString("date");
                int createdBy = rs.getInt("created_by");

                return new Event(eventId, title, description, date, createdBy);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // Get all events created by a specific admin
    public List<Event> getEventsByAdmin(int adminId) {
        String sql = "SELECT event_id, title, description, date, created_by FROM events WHERE created_by = ? ORDER BY date DESC";
        List<Event> events = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, adminId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                int eventId = rs.getInt("event_id");
                String title = rs.getString("title");
                String description = rs.getString("description");
                String date = rs.getString("date");
                int createdBy = rs.getInt("created_by");

                events.add(new Event(eventId, title, description, date, createdBy));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return events;
    }

    // Delete event
    public boolean deleteEvent(int eventId) {
        String sql = "DELETE FROM events WHERE event_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, eventId);
            int rowsDeleted = pstmt.executeUpdate();
            return rowsDeleted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
