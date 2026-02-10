package com.controller;

import java.io.IOException;
import java.sql.Connection;

import com.DAO.StudentAuthDAO;
import com.model.Student;
import com.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/studentLogin")
public class StudentLoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    DBConnection db;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            db = new DBConnection();
            Connection conn = db.getConnection();
            StudentAuthDAO dao = new StudentAuthDAO(conn);

            if ("register".equals(action)) {
                String username = request.getParameter("username");
                String email = request.getParameter("email");
                String password = request.getParameter("password");

                if (dao.isStudentExists(username)) {
                    response.getWriter().write("<script>alert('User already exists!'); window.location='studentLogin.jsp';</script>");
                    return;
                }

                Student student = new Student();
                student.setName(username);
                student.setEmail(email);
                student.setRollNo("N/A");
                student.setDepartment("N/A");

                dao.registerStudent(student, password);
                response.getWriter().write("<script>alert('Registration successful! Please login.'); window.location='studentLogin.jsp';</script>");
            }
            else if ("login".equals(action)) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");

                if (dao.validateStudent(username, password)) {
                    HttpSession session = request.getSession();
                    session.setAttribute("studentUser", username);
                    response.sendRedirect("studentDashboard.jsp");
                } else {
                    response.getWriter().write("<script>alert('Invalid credentials!'); window.location='studentLogin.jsp';</script>");
                }
            }
            else {
                response.getWriter().write("<script>alert('Invalid action!'); window.location='studentLogin.jsp';</script>");
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
