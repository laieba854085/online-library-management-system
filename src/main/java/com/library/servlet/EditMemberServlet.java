package com.library.servlet;

import java.io.IOException;
import java.sql.*;

import com.library.util.DBUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/EditMemberServlet")
public class EditMemberServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Display form with existing data
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String username = "";
        String password = "";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM member WHERE id = ?")) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                username = rs.getString("username");
                password = rs.getString("password");
            }

            request.setAttribute("id", id);
            request.setAttribute("username", username);
            request.setAttribute("password", password);

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("edit_member.jsp").forward(request, response);
    }
}