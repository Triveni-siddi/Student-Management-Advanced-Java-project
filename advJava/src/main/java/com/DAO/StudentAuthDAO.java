package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.Student;

public class StudentAuthDAO {

    private Connection conn;

    // Constructor to receive connection from servlet
    public StudentAuthDAO(Connection conn) {
        this.conn = conn;
    }

    // Check if a student already exists
    public boolean isStudentExists(String username) {
        boolean exists = false;
        String query = "SELECT * FROM students WHERE name = ?";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            exists = rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return exists;
    }

    // Register a new student
    public boolean registerStudent(Student student, String password) {
        boolean success = false;
        String query = "INSERT INTO students (name, roll_no, department, email, password) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, student.getName());
            ps.setString(2, student.getRollNo());
            ps.setString(3, student.getDepartment());
            ps.setString(4, student.getEmail());
            ps.setString(5, password);
            success = ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }

    // Validate login credentials
    public boolean validateStudent(String username, String password) {
        boolean valid = false;
        String query = "SELECT * FROM students WHERE name = ? AND password = ?";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            valid = rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return valid;
    }
}
