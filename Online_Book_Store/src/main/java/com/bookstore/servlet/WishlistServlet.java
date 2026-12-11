package com.bookstore.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.bookstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/WishlistServlet")
public class WishlistServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Object userObject = session.getAttribute("userId");

        // Login check
        if (userObject == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(userObject.toString());

        String bookIdParameter = request.getParameter("bookId");

        if (bookIdParameter == null || bookIdParameter.trim().isEmpty()) {
            response.sendRedirect("wishlist.jsp");
            return;
        }

        int bookId = Integer.parseInt(bookIdParameter);

        Connection con = null;
        PreparedStatement checkPs = null;
        PreparedStatement insertPs = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            // Check whether book is already in wishlist
            String checkSql =
                    "SELECT wishlist_id " +
                    "FROM wishlist " +
                    "WHERE user_id = ? AND book_id = ?";

            checkPs = con.prepareStatement(checkSql);

            checkPs.setInt(1, userId);
            checkPs.setInt(2, bookId);

            rs = checkPs.executeQuery();

            if (!rs.next()) {

                // Add book to wishlist
                String insertSql =
                        "INSERT INTO wishlist (user_id, book_id) " +
                        "VALUES (?, ?)";

                insertPs = con.prepareStatement(insertSql);

                insertPs.setInt(1, userId);
                insertPs.setInt(2, bookId);

                insertPs.executeUpdate();
            }

            response.sendRedirect("wishlist.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html;charset=UTF-8");

            response.getWriter().println(
                    "<h2>Wishlist Error</h2>"
            );

            response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            try {
                if (rs != null) rs.close();
            } catch (Exception e) {}

            try {
                if (checkPs != null) checkPs.close();
            } catch (Exception e) {}

            try {
                if (insertPs != null) insertPs.close();
            } catch (Exception e) {}

            try {
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }
}