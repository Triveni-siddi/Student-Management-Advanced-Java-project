package com.controller;

import java.io.IOException;
import java.sql.Connection;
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

@WebServlet("/editStudent")
public class EditStudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DBConnection db;
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        try {
        	db = new DBConnection();
            Connection conn = db.getConnection();
            StudentDAO dao = new StudentDAO(conn);
            Student student=new Student();
			Student s = dao.getStudentById(student);

            req.setAttribute("student", s);
            RequestDispatcher rd = req.getRequestDispatcher("editStudent.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        try {
        	db = new DBConnection();
            Connection conn = db.getConnection();
           
            StudentDAO dao = new StudentDAO(conn);
            Student s = new Student();

            s.setId(Integer.parseInt(req.getParameter("id")));
            s.setName(req.getParameter("name"));
            s.setRollNo(req.getParameter("roll_no"));
            s.setDepartment(req.getParameter("department"));
            s.setEmail(req.getParameter("email"));

            dao.updateStudent(s);

            // After updating, show updated list
            List<Student> list = dao.getAllStudents();
            req.setAttribute("studentList", list);
            RequestDispatcher rd = req.getRequestDispatcher("faculty.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
