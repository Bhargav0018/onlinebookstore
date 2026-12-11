package com.bookstore.servlet;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.bookstore.util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                throw new Exception("Database connection failed!");
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {

                HttpSession session = request.getSession();

                session.setAttribute("userId", rs.getInt("user_id"));
                session.setAttribute("userEmail", email);
                session.setAttribute("userName", rs.getString("name"));

                response.sendRedirect("dashboard.jsp");

            } else {

                PrintWriter out = response.getWriter();

                request.setAttribute("error", "Invalid username or password");

                RequestDispatcher rd =
                        request.getRequestDispatcher("login.jsp");

                rd.forward(request, response);
               
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            PrintWriter out = response.getWriter();

            out.println("<h2>Login Error</h2>");
            out.println("<p>" + e.getMessage() + "</p>");
        }
    }
}