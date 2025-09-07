package com.library.servlet;

import java.io.IOException;
import java.sql.*;

import com.library.util.DBUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterMemberServlet")
public class RegisterMemberServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try (Connection conn = DBUtil.getConnection()) {
            // Check if user already exists
            PreparedStatement checkStmt = conn.prepareStatement("SELECT * FROM member WHERE username = ?");
            checkStmt.setString(1, username);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // Username already exists
                response.sendRedirect("RegisterMember.jsp?msg=fail");
            } else {
                // Insert new member
                PreparedStatement ps = conn.prepareStatement("INSERT INTO member (username, password) VALUES (?, ?)");
                ps.setString(1, username);
                ps.setString(2, password);

                int row = ps.executeUpdate();
                if (row > 0) {
                    response.sendRedirect("RegisterMember.jsp?msg=success");
                } else {
                    response.sendRedirect("RegisterMember.jsp?msg=fail");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}