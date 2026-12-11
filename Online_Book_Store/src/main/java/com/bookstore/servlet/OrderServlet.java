package com.bookstore.servlet;

import java.io.IOException;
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

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        Connection con = null;

        try {

            con = DBConnection.getConnection();

            if (con == null) {
                throw new Exception("Database connection failed!");
            }

            con.setAutoCommit(false);

            // -----------------------------------
            // STEP 1: Calculate Cart Total
            // -----------------------------------

            String cartSql =
                "SELECT c.book_id, c.quantity, b.price " +
                "FROM cart c " +
                "JOIN books b ON c.book_id = b.book_id " +
                "WHERE c.user_id = ?";

            PreparedStatement cartPs =
                con.prepareStatement(cartSql);

            cartPs.setInt(1, userId);

            ResultSet cartRs =
                cartPs.executeQuery();

            double totalAmount = 0;

            boolean cartHasItems = false;

            while (cartRs.next()) {

                cartHasItems = true;

                int quantity =
                    cartRs.getInt("quantity");

                double price =
                    cartRs.getDouble("price");

                totalAmount += quantity * price;
            }

            cartRs.close();
            cartPs.close();


            // -----------------------------------
            // STEP 2: Check Empty Cart
            // -----------------------------------

            if (!cartHasItems) {

                con.rollback();

                response.setContentType("text/html");

                response.getWriter().println(
                    "<h2>Your cart is empty!</h2>"
                );

                response.getWriter().println(
                    "<a href='BookServlet'>Continue Shopping</a>"
                );

                return;
            }


            // -----------------------------------
            // STEP 3: Insert Order
            // -----------------------------------

            String orderSql =
                "INSERT INTO orders " +
                "(user_id, total_amount, status) " +
                "VALUES (?, ?, ?)";

            PreparedStatement orderPs =
                con.prepareStatement(
                    orderSql,
                    PreparedStatement.RETURN_GENERATED_KEYS
                );

            orderPs.setInt(1, userId);
            orderPs.setDouble(2, totalAmount);
            orderPs.setString(3, "Pending");

            orderPs.executeUpdate();

            ResultSet generatedKeys =
                orderPs.getGeneratedKeys();

            int orderId = 0;

            if (generatedKeys.next()) {

                orderId =
                    generatedKeys.getInt(1);
            }

            generatedKeys.close();
            orderPs.close();


            // -----------------------------------
            // STEP 4: Insert Order Items
            // -----------------------------------

            String itemsSql =
                "SELECT c.book_id, c.quantity, b.price " +
                "FROM cart c " +
                "JOIN books b ON c.book_id = b.book_id " +
                "WHERE c.user_id = ?";

            PreparedStatement itemsPs =
                con.prepareStatement(itemsSql);

            itemsPs.setInt(1, userId);

            ResultSet itemsRs =
                itemsPs.executeQuery();


            String insertItemSql =
                "INSERT INTO order_items " +
                "(order_id, book_id, quantity, price) " +
                "VALUES (?, ?, ?, ?)";

            PreparedStatement itemPs =
                con.prepareStatement(insertItemSql);


            while (itemsRs.next()) {

                int bookId =
                    itemsRs.getInt("book_id");

                int quantity =
                    itemsRs.getInt("quantity");

                double price =
                    itemsRs.getDouble("price");

                itemPs.setInt(1, orderId);
                itemPs.setInt(2, bookId);
                itemPs.setInt(3, quantity);
                itemPs.setDouble(4, price);

                itemPs.executeUpdate();
            }

            itemsRs.close();
            itemsPs.close();
            itemPs.close();


            // -----------------------------------
            // STEP 5: Clear Cart
            // -----------------------------------

            String deleteCartSql =
                "DELETE FROM cart WHERE user_id = ?";

            PreparedStatement deletePs =
                con.prepareStatement(deleteCartSql);

            deletePs.setInt(1, userId);

            deletePs.executeUpdate();

            deletePs.close();


            // -----------------------------------
            // STEP 6: Commit Everything
            // -----------------------------------

            con.commit();

            response.sendRedirect(
                "order_success.jsp?orderId=" + orderId
            );


        } catch (Exception e) {

            try {

                if (con != null) {
                    con.rollback();
                }

            } catch (Exception rollbackError) {
                rollbackError.printStackTrace();
            }

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Order Failed!</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            try {

                if (con != null) {
                    con.close();
                }

            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}