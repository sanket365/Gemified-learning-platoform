package com.nt;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class RegistrationServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Get parameters from form
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String childName = request.getParameter("childName");
        String childAgeStr = request.getParameter("childAge");
        String childStd = request.getParameter("childStd");

        int childAge = 0;
        try {
            childAge = Integer.parseInt(childAgeStr);
        } catch (NumberFormatException e) {
            out.println("<h3 style='color:red'>Invalid child age!</h3>");
            return;
        }

        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to DB
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/gamified_learning", "root", "root123");

            // Insert query
            String sql = "INSERT INTO users(username, email, password, child_name, child_age, child_standard) "
                       + "VALUES(?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, email);
            ps.setString(3, password);  // ⚠️ You should hash this before storing
            ps.setString(4, childName);
            ps.setInt(5, childAge);
            ps.setString(6, childStd);

            int i = ps.executeUpdate();

            if (i > 0) {
                // success → redirect to login page
                response.sendRedirect("login.html");
            } else {
                out.println("<h3 style='color:red'>❌ Registration Failed. Try Again!</h3>");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
        }
    }
}
