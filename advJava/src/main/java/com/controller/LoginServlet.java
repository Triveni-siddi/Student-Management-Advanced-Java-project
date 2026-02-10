package com.controller;

import java.io.IOException;
import java.sql.*;

import com.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DBConnection db;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String username = req.getParameter("username");
		String password = req.getParameter("password");

		try {
			db = new DBConnection();
			Connection conn = db.getConnection();

			PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE username=? AND password=?");
			ps.setString(1, username);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				String role = rs.getString("role");

				HttpSession session = req.getSession();
				session.setAttribute("username", username);
				session.setAttribute("role", role);

				if ("faculty".equalsIgnoreCase(role)) {
					// Redirect to StudentController instead of faculty.jsp
					res.sendRedirect("student");
				} else {
					res.sendRedirect("login.jsp?error=InvalidRole");
				}
			} else {
				res.sendRedirect("login.jsp?error=InvalidCredentials");
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
