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

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	DBConnection db;

	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		int id = Integer.parseInt(req.getParameter("id"));

		try {
			db = new DBConnection();
			Connection conn = db.getConnection();
			StudentDAO dao = new StudentDAO(conn);
			Student s = new Student();
			dao.getStudentById(id);

			req.setAttribute("student", s);
			RequestDispatcher rd = req.getRequestDispatcher("deleteStudent.jsp");
			rd.forward(req, res);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		int id = Integer.parseInt(req.getParameter("id"));

		try {
			db = new DBConnection();
			Connection conn = db.getConnection();
			StudentDAO dao = new StudentDAO(conn);
			
			dao.deleteStudent(id);

			List<Student> list = dao.getAllStudents();
			req.setAttribute("studentList", list);

			RequestDispatcher rd = req.getRequestDispatcher("faculty.jsp");
			rd.forward(req, res);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
