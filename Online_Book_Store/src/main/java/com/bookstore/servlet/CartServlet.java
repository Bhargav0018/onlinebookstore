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

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        /* ================= LOGIN CHECK ================= */

        Object userObject = session.getAttribute("userId");

        if (userObject == null) {

            response.sendRedirect("login.jsp");

            return;
        }

        int userId =
                Integer.parseInt(userObject.toString());


        /* ================= BOOK ID ================= */

        String bookIdParameter =
                request.getParameter("bookId");

        if (bookIdParameter == null ||
            bookIdParameter.trim().isEmpty()) {

            response.sendRedirect("BookServlet");

            return;
        }

        int bookId;

        try {

            bookId =
                    Integer.parseInt(bookIdParameter);

        } catch (NumberFormatException e) {

            response.sendRedirect("BookServlet");

            return;
        }


        Connection con = null;

        PreparedStatement checkPs = null;
        PreparedStatement insertPs = null;
        PreparedStatement updatePs = null;
        PreparedStatement stockPs = null;

        ResultSet rs = null;


        try {

            con = DBConnection.getConnection();


            /* ================= CHECK BOOK ================= */

            String stockSql =
                    "SELECT stock FROM books " +
                    "WHERE book_id = ?";

            stockPs =
                    con.prepareStatement(stockSql);

            stockPs.setInt(1, bookId);

            rs =
                    stockPs.executeQuery();


            if (!rs.next()) {

                response.sendRedirect("BookServlet");

                return;
            }


            int stock =
                    rs.getInt("stock");


            rs.close();
            stockPs.close();


            /* ================= STOCK CHECK ================= */

            if (stock <= 0) {

                session.setAttribute(
                        "cartMessage",
                        "Sorry! This book is out of stock."
                );

                response.sendRedirect("BookServlet");

                return;
            }


            /* ================= CHECK CART ================= */

            String checkSql =
                    "SELECT cart_id, quantity " +
                    "FROM cart " +
                    "WHERE user_id = ? " +
                    "AND book_id = ?";


            checkPs =
                    con.prepareStatement(checkSql);

            checkPs.setInt(1, userId);
            checkPs.setInt(2, bookId);

            rs =
                    checkPs.executeQuery();


            if (rs.next()) {

                /* ================= UPDATE QUANTITY ================= */

                int cartId =
                        rs.getInt("cart_id");

                int oldQuantity =
                        rs.getInt("quantity");


                if (oldQuantity >= stock) {

                    session.setAttribute(
                            "cartMessage",
                            "You cannot add more than available stock."
                    );

                } else {

                    String updateSql =
                            "UPDATE cart " +
                            "SET quantity = quantity + 1 " +
                            "WHERE cart_id = ?";


                    updatePs =
                            con.prepareStatement(updateSql);

                    updatePs.setInt(1, cartId);

                    updatePs.executeUpdate();

                    session.setAttribute(
                            "cartMessage",
                            "Book quantity updated in cart!"
                    );
                }

            } else {

                /* ================= INSERT NEW BOOK ================= */

                String insertSql =
                        "INSERT INTO cart " +
                        "(user_id, book_id, quantity) " +
                        "VALUES (?, ?, ?)";


                insertPs =
                        con.prepareStatement(insertSql);

                insertPs.setInt(1, userId);
                insertPs.setInt(2, bookId);
                insertPs.setInt(3, 1);

                insertPs.executeUpdate();


                session.setAttribute(
                        "cartMessage",
                        "Book added to cart successfully!"
                );
            }


            /* ================= GO TO CART ================= */

            response.sendRedirect("cart.jsp");


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Cart Error</h2>"
            );

            response.getWriter().println(
                    "<p>" +
                    e.getMessage() +
                    "</p>"
            );


        } finally {


            try {

                if (rs != null)
                    rs.close();

            } catch (Exception e) {}


            try {

                if (checkPs != null)
                    checkPs.close();

            } catch (Exception e) {}


            try {

                if (insertPs != null)
                    insertPs.close();

            } catch (Exception e) {}


            try {

                if (updatePs != null)
                    updatePs.close();

            } catch (Exception e) {}


            try {

                if (stockPs != null)
                    stockPs.close();

            } catch (Exception e) {}


            try {

                if (con != null)
                    con.close();

            } catch (Exception e) {}

        }

    }
}