package com.controller;

import java.io.IOException;
import java.sql.*;
import java.util.List;

import com.DAO.StudentDAO;
import com.model.Student;
import com.utility.DBConnection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/student")
public class StudentController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    DBConnection db;
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
        	db = new DBConnection();
            Connection conn = db.getConnection();
            StudentDAO dao = new StudentDAO(conn);
            List<Student> list = dao.getAllStudents();

            req.setAttribute("studentList", list);
            RequestDispatcher rd = req.getRequestDispatcher("faculty.jsp");
            rd.forward(req, res);

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String rollNo = req.getParameter("roll_no");
        String department = req.getParameter("department");
        String email = req.getParameter("email");

        try {
        	db = new DBConnection();
            Connection conn = db.getConnection();

            StudentDAO dao = new StudentDAO(conn);
            Student newStudent = new Student();
            newStudent.setName(name);
            newStudent.setRollNo(rollNo);
            newStudent.setDepartment(department);
            newStudent.setEmail(email);

            //  Insert new student into DB
            dao.addStudent(newStudent);

            conn.close();

            //  Redirect to refresh the updated list
            res.sendRedirect("student");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

