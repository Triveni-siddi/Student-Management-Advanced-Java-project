package com.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	public Connection getConnection() {
		// Loading the driver
		Connection con=null;;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");

			// Establishing the connection
			System.out.println("form connection class ");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3307/collegemanagement", "root", "root");

		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return con;

	}
}
