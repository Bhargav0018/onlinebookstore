package com.bookstore.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.bookstore.util.DBConnection;

@WebServlet("/AddBookServlet")
public class AddBookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        // Check Admin Login
        if (session == null ||
            session.getAttribute("adminUsername") == null) {

            response.sendRedirect("admin_login.jsp");
            return;
        }

        // Get form values
        String title =
                request.getParameter("title");

        String author =
                request.getParameter("author");

        double price =
                Double.parseDouble(
                    request.getParameter("price")
                );

        String category =
                request.getParameter("category");

        int stock =
                Integer.parseInt(
                    request.getParameter("stock")
                );

        String description =
                request.getParameter("description");

        String image =
                request.getParameter("image");


        String sql =
            "INSERT INTO books " +
            "(title, author, price, category, stock, description, image) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?)";


        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, author);
            ps.setDouble(3, price);
            ps.setString(4, category);
            ps.setInt(5, stock);
            ps.setString(6, description);
            ps.setString(7, image);

            int result =
                    ps.executeUpdate();


            ps.close();
            con.close();


            if (result > 0) {

                response.sendRedirect(
                    "admin_books.jsp?success=BookAdded"
                );

            } else {

                response.setContentType(
                    "text/html;charset=UTF-8"
                );

                response.getWriter().println(
                    "<h2>Book could not be added!</h2>"
                );

            }


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Error Adding Book</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}
