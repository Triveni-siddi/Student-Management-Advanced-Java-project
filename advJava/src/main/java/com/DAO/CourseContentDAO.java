package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.model.CourseContent;

public class CourseContentDAO {
	private Connection conn;

	public CourseContentDAO(Connection conn) {
		this.conn = conn;
	}

	public boolean addCourseContent(CourseContent course) throws SQLException {
		String sql = "INSERT INTO course_content (content_name, description, link1, link2, link3) VALUES (?, ?, ?, ?, ?)";
		PreparedStatement ps = conn.prepareStatement(sql);
		ps.setString(1, course.getContentName());
		ps.setString(2, course.getDescription());
		ps.setString(3, course.getLink1());
		ps.setString(4, course.getLink2());
		ps.setString(5, course.getLink3());

		int rows = ps.executeUpdate();
		return rows > 0;
	}
}
