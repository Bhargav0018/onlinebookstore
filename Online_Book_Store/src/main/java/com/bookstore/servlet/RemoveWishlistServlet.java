package com.bookstore.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.bookstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/RemoveWishlistServlet")
public class RemoveWishlistServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        /* ================= LOGIN CHECK ================= */

        Object userObject =
                session.getAttribute("userId");

        if (userObject == null) {

            response.sendRedirect("login.jsp");

            return;
        }

        int userId =
                Integer.parseInt(
                        userObject.toString()
                );


        /* ================= BOOK ID ================= */

        String bookIdParameter =
                request.getParameter("bookId");


        if (bookIdParameter == null ||
            bookIdParameter.trim().isEmpty()) {

            response.sendRedirect("wishlist.jsp");

            return;
        }


        int bookId;


        try {

            bookId =
                    Integer.parseInt(bookIdParameter);

        } catch (NumberFormatException e) {

            response.sendRedirect("wishlist.jsp");

            return;
        }


        Connection con = null;

        PreparedStatement ps = null;


        try {

            con =
                    DBConnection.getConnection();


            /* ================= DELETE WISHLIST ================= */

            String sql =

                    "DELETE FROM wishlist " +
                    "WHERE user_id = ? " +
                    "AND book_id = ?";


            ps =
                    con.prepareStatement(sql);


            ps.setInt(1, userId);

            ps.setInt(2, bookId);


            int rowsDeleted =
                    ps.executeUpdate();


            /* ================= MESSAGE ================= */

            if (rowsDeleted > 0) {

                session.setAttribute(
                        "wishlistMessage",
                        "Book removed from wishlist successfully!"
                );

            } else {

                session.setAttribute(
                        "wishlistMessage",
                        "Book was not found in your wishlist."
                );

            }


            /* ================= RETURN TO WISHLIST ================= */

            response.sendRedirect(
                    "wishlist.jsp"
            );


        } catch (Exception e) {

            e.printStackTrace();


            response.setContentType(
                    "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                    "<h2>Wishlist Error</h2>"
            );


            response.getWriter().println(
                    "<p>" +
                    e.getMessage() +
                    "</p>"
            );


        } finally {


            try {

                if (ps != null)
                    ps.close();

            } catch (Exception e) {}


            try {

                if (con != null)
                    con.close();

            } catch (Exception e) {}

        }

    }

}