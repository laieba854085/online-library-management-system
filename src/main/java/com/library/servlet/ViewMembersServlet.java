package com.library.servlet;

import java.io.IOException; import java.io.PrintWriter; import java.sql.*; import java.util.ArrayList; import java.util.List;

import com.library.util.DBUtil; import jakarta.servlet.ServletException; import jakarta.servlet.annotation.WebServlet; import jakarta.servlet.http.*;

@WebServlet("/ViewMembersServlet") public class ViewMembersServlet extends HttpServlet { private static final long serialVersionUID = 1L;

public static class Member {
    public int id;
    public String username;
    public String password;

    public Member(int id, String username, String password) {
        this.id = id;
        this.username = username;
        this.password = password;
    }
}

protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    response.setContentType("text/html");
    PrintWriter out = response.getWriter();

    List<Member> members = new ArrayList<>();

    try (Connection conn = DBUtil.getConnection();
         PreparedStatement ps = conn.prepareStatement("SELECT * FROM member");
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            members.add(new Member(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password")
            ));
        }

    } catch (Exception e) {
        e.printStackTrace();
        out.println("<p>Error: " + e.getMessage() + "</p>");
        return;
    }

    // HTML with Bootstrap
    out.println("<!DOCTYPE html>");
    out.println("<html><head><title>View Members</title>");
    out.println("<link rel='stylesheet' href='https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css'>");
    out.println("</head><body>");

    out.println("<div class='container mt-5'>");
    out.println("<h2 class='text-center mb-4'>Registered Members</h2>");
    out.println("<table class='table table-bordered table-striped'>");
    out.println("<thead class='thead-dark'><tr><th>ID</th><th>Username</th><th>Password</th><th>Actions</th></tr></thead>");
    out.println("<tbody>");

    if (members.isEmpty()) {
        out.println("<tr><td colspan='4' class='text-center'>No members found.</td></tr>");
    } else {
        for (Member m : members) {
            out.println("<tr>");
            out.println("<td>" + m.id + "</td>");
            out.println("<td>" + m.username + "</td>");
            out.println("<td>" + m.password + "</td>");
            out.println("<td>");
            out.println("<a href='EditMemberServlet?id=" + m.id + "' class='btn btn-warning btn-sm mr-2'>Edit</a>");
            out.println("<a href='DeleteMemberServlet?id=" + m.id + "' class='btn btn-danger btn-sm' onclick=\"return confirm('Are you sure you want to delete this member?');\">Delete</a>");
            out.println("</td>");
            out.println("</tr>");
        }
    }

    out.println("</tbody></table>");
    out.println("<a href='adminDashboard.jsp' class='btn btn-secondary'>Back to Dashboard</a>");
    out.println("</div></body></html>");
}

}