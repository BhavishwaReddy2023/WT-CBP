package com.campusevent.dao;

import com.campusevent.models.Registration;
import com.campusevent.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RegistrationDAO {

    // Register student for an event
    public boolean registerForEvent(int studentId, int eventId) {
        String sql = "INSERT INTO registrations (student_id, event_id) VALUES (?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            pstmt.setInt(2, eventId);

            int rowsInserted = pstmt.executeUpdate();
            return rowsInserted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Check if student is already registered for an event
    public boolean isStudentRegistered(int studentId, int eventId) {
        String sql = "SELECT id FROM registrations WHERE student_id = ? AND event_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            pstmt.setInt(2, eventId);

            ResultSet rs = pstmt.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all registrations for a specific event
    public List<Registration> getRegistrationsByEvent(int eventId) {
        String sql = "SELECT id, student_id, event_id FROM registrations WHERE event_id = ?";
        List<Registration> registrations = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, eventId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                int studentId = rs.getInt("student_id");
                int eventIdFromDB = rs.getInt("event_id");

                registrations.add(new Registration(id, studentId, eventIdFromDB));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return registrations;
    }

    // Get all registrations for a specific student
    public List<Registration> getRegistrationsByStudent(int studentId) {
        String sql = "SELECT id, student_id, event_id FROM registrations WHERE student_id = ?";
        List<Registration> registrations = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                int studentIdFromDB = rs.getInt("student_id");
                int eventId = rs.getInt("event_id");

                registrations.add(new Registration(id, studentIdFromDB, eventId));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return registrations;
    }

    // Get registration count for an event
    public int getRegistrationCount(int eventId) {
        String sql = "SELECT COUNT(*) as count FROM registrations WHERE event_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, eventId);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                return rs.getInt("count");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // Delete registration
    public boolean deleteRegistration(int registrationId) {
        String sql = "DELETE FROM registrations WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, registrationId);
            int rowsDeleted = pstmt.executeUpdate();
            return rowsDeleted > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
