package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DBConnection db;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		String username = req.getParameter("username");
		String password = req.getParameter("password");
		String email = req.getParameter("email");

		try {
			db = new DBConnection();
			Connection conn = db.getConnection();

			// Check if username already exists
			String checkQuery = "SELECT * FROM users WHERE username = ?";
			PreparedStatement checkPs = conn.prepareStatement(checkQuery);
			checkPs.setString(1, username);
			ResultSet rs = checkPs.executeQuery();

			if (rs.next()) {
				// Username already exists → redirect back with a message
				res.sendRedirect("index.jsp?msg=exists");
			} else {
				// Insert new user
				String sql = "INSERT INTO users (username, password, email, role) VALUES (?, ?, ?, 'faculty')";
				PreparedStatement ps = conn.prepareStatement(sql);
				ps.setString(1, username);
				ps.setString(2, password);
				ps.setString(3, email);
				ps.executeUpdate();

				// Redirect to login with success message
				res.sendRedirect("login.jsp?msg=registered");
			}

			conn.close();

		} catch (Exception e) {
			e.printStackTrace();
			res.sendRedirect("index.jsp?msg=error");
		}
	}
}
