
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

@WebServlet("/DeleteBookServlet")
public class DeleteBookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        /* ================= ADMIN LOGIN CHECK ================= */

        if (session.getAttribute("adminUsername") == null) {

            response.sendRedirect("admin_login.jsp");

            return;
        }


        /* ================= BOOK ID ================= */

        String bookIdParam =
                request.getParameter("bookId");


        if (bookIdParam == null ||
            bookIdParam.trim().isEmpty()) {

            response.sendRedirect("AdminBooksServlet");

            return;
        }


        int bookId;


        try {

            bookId =
                    Integer.parseInt(bookIdParam);

        } catch (NumberFormatException e) {

            response.sendRedirect("AdminBooksServlet");

            return;
        }


        Connection con = null;

        PreparedStatement wishlistPs = null;
        PreparedStatement cartPs = null;
        PreparedStatement deletePs = null;


        try {

            con = DBConnection.getConnection();

            con.setAutoCommit(false);


            /* =================================================
               REMOVE BOOK FROM WISHLIST FIRST
               ================================================= */

            String wishlistSql =
                    "DELETE FROM wishlist " +
                    "WHERE book_id = ?";


            wishlistPs =
                    con.prepareStatement(wishlistSql);

            wishlistPs.setInt(1, bookId);

            wishlistPs.executeUpdate();


            /* =================================================
               REMOVE BOOK FROM CART
               ================================================= */

            String cartSql =
                    "DELETE FROM cart " +
                    "WHERE book_id = ?";


            cartPs =
                    con.prepareStatement(cartSql);

            cartPs.setInt(1, bookId);

            cartPs.executeUpdate();


            /* =================================================
               DELETE BOOK
               ================================================= */

            String deleteSql =
                    "DELETE FROM books " +
                    "WHERE book_id = ?";


            deletePs =
                    con.prepareStatement(deleteSql);

            deletePs.setInt(1, bookId);


            int rows =
                    deletePs.executeUpdate();


            if (rows > 0) {

                con.commit();


                session.setAttribute(
                        "adminMessage",
                        "Book deleted successfully!"
                );

            } else {

                con.rollback();


                session.setAttribute(
                        "adminMessage",
                        "Book not found."
                );
            }


            /* ================= BACK TO BOOK LIST ================= */

            response.sendRedirect(
                    "AdminBooksServlet"
            );


        } catch (Exception e) {

            e.printStackTrace();


            try {

                if (con != null) {

                    con.rollback();
                }

            } catch (Exception rollbackError) {

                rollbackError.printStackTrace();
            }


            response.setContentType(
                    "text/html;charset=UTF-8"
            );


            response.getWriter().println(
                    "<h2>Delete Book Failed</h2>"
            );


            response.getWriter().println(
                    "<p>" +
                    e.getMessage() +
                    "</p>"
            );


        } finally {


            try {

                if (wishlistPs != null)
                    wishlistPs.close();

            } catch (Exception e) {}


            try {

                if (cartPs != null)
                    cartPs.close();

            } catch (Exception e) {}


            try {

                if (deletePs != null)
                    deletePs.close();

            } catch (Exception e) {}


            try {

                if (con != null)
                    con.close();

            } catch (Exception e) {}
        }
    }
}