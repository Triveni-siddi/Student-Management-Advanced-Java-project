package com.controller;

import java.io.IOException;
import java.sql.Connection;

import com.DAO.CourseContentDAO;
import com.model.CourseContent;
import com.utility.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/courseContent")
public class CourseContentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String contentName = request.getParameter("contentName");
		String description = request.getParameter("description");
		String link1 = request.getParameter("link1");
		String link2 = request.getParameter("link2");
		String link3 = request.getParameter("link3");

		try {
			DBConnection db = new DBConnection();
			Connection conn = db.getConnection();
			CourseContentDAO dao = new CourseContentDAO(conn);

			CourseContent course = new CourseContent();
			course.setContentName(contentName);
			course.setDescription(description);
			course.setLink1(link1);
			course.setLink2(link2);
			course.setLink3(link3);

			dao.addCourseContent(course);
			conn.close();

			response.getWriter().write(
					"<script>alert('Course content added successfully!'); window.location='student';</script>");
		} catch (Exception e) {
			e.printStackTrace();
			response.getWriter().write(
					"<script>alert('Error adding course content.'); window.location='addCourseContent.jsp';</script>");
		}
	}
}
