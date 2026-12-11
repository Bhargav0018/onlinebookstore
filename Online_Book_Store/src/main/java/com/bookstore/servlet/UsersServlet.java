package com.bookstore.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.bookstore.util.DBConnection;

@WebServlet("/UsersServlet")
public class UsersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Admin login check
        if (session == null ||
            session.getAttribute("adminUsername") == null) {

            response.sendRedirect("admin_login.jsp");
            return;
        }

        List<String[]> users = new ArrayList<>();

        String sql =
            "SELECT user_id, name, email, phone " +
            "FROM users " +
            "ORDER BY user_id DESC";

        try {

            Connection con =
                DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ResultSet rs =
                ps.executeQuery();

            while (rs.next()) {

                String[] user = new String[4];

                user[0] =
                    String.valueOf(
                        rs.getInt("user_id")
                    );

                user[1] =
                    rs.getString("name");

                user[2] =
                    rs.getString("email");

                user[3] =
                    rs.getString("phone");

                users.add(user);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute(
                "users",
                users
            );

            request.getRequestDispatcher(
                "admin_users.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Error Loading Users</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}