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

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        /* ================= LOGIN CHECK ================= */

        Object userObject = session.getAttribute("userId");

        if (userObject == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(userObject.toString());


        /* ================= FORM DATA ================= */

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        String paymentMethod =
                request.getParameter("paymentMethod");

        String upiId =
                request.getParameter("upiId");


        /* ================= PAYMENT VALIDATION ================= */

        if (paymentMethod == null ||
            paymentMethod.trim().isEmpty()) {

            response.sendRedirect("payment.jsp?error=payment");
            return;
        }


        if ("UPI".equalsIgnoreCase(paymentMethod)) {

            if (upiId == null ||
                upiId.trim().isEmpty()) {

                response.sendRedirect("payment.jsp?error=upi");
                return;
            }
        }


        Connection con = null;

        PreparedStatement totalPs = null;
        ResultSet totalRs = null;

        PreparedStatement orderPs = null;
        ResultSet generatedKeys = null;

        PreparedStatement cartPs = null;
        ResultSet cartRs = null;

        PreparedStatement itemPs = null;

        PreparedStatement stockPs = null;

        PreparedStatement deletePs = null;


        try {

            /* ================= DATABASE CONNECTION ================= */

            con = DBConnection.getConnection();

            con.setAutoCommit(false);


            /* ================= CART TOTAL ================= */

            String totalSql =
                    "SELECT SUM(b.price * c.quantity) AS total_amount " +
                    "FROM cart c " +
                    "JOIN books b ON c.book_id = b.book_id " +
                    "WHERE c.user_id = ?";


            totalPs = con.prepareStatement(totalSql);

            totalPs.setInt(1, userId);

            totalRs = totalPs.executeQuery();


            double totalAmount = 0;


            if (totalRs.next()) {

                totalAmount =
                        totalRs.getDouble("total_amount");
            }


            totalRs.close();
            totalRs = null;

            totalPs.close();
            totalPs = null;


            /* ================= EMPTY CART CHECK ================= */

            if (totalAmount <= 0) {

                con.rollback();

                response.sendRedirect("cart.jsp?error=empty");

                return;
            }


            /* ================= CHECK STOCK ================= */

            String stockCheckSql =
                    "SELECT c.book_id, " +
                    "c.quantity, " +
                    "b.stock " +
                    "FROM cart c " +
                    "JOIN books b ON c.book_id = b.book_id " +
                    "WHERE c.user_id = ?";


            cartPs = con.prepareStatement(stockCheckSql);

            cartPs.setInt(1, userId);

            cartRs = cartPs.executeQuery();


            while (cartRs.next()) {

                int bookId =
                        cartRs.getInt("book_id");

                int quantity =
                        cartRs.getInt("quantity");

                int stock =
                        cartRs.getInt("stock");


                if (quantity > stock) {

                    con.rollback();

                    response.setContentType(
                            "text/html;charset=UTF-8"
                    );

                    response.getWriter().println(
                            "<html><head><title>Order Failed</title>"
                            + "<style>"
                            + "body{font-family:Arial;"
                            + "background:linear-gradient(135deg,#667eea,#764ba2);"
                            + "text-align:center;padding-top:100px;}"
                            + ".box{background:white;padding:40px;"
                            + "border-radius:20px;display:inline-block;"
                            + "box-shadow:0 10px 30px rgba(0,0,0,.2);}"
                            + "h2{color:#dc3545;}"
                            + "a{display:inline-block;margin-top:20px;"
                            + "padding:12px 25px;background:#667eea;"
                            + "color:white;text-decoration:none;"
                            + "border-radius:25px;}"
                            + "</style></head><body>"
                            + "<div class='box'>"
                            + "<h2>⚠️ Order Cannot Be Placed</h2>"
                            + "<p>Book ID "
                            + bookId
                            + " does not have enough stock.</p>"
                            + "<a href='cart.jsp'>Back to Cart</a>"
                            + "</div></body></html>"
                    );

                    return;
                }
            }


            cartRs.close();
            cartRs = null;

            cartPs.close();
            cartPs = null;


            /* ================= CREATE ORDER ================= */

            String orderSql =
                    "INSERT INTO orders " +
                    "(user_id, total_amount, status) " +
                    "VALUES (?, ?, ?)";


            orderPs =
                    con.prepareStatement(
                            orderSql,
                            PreparedStatement.RETURN_GENERATED_KEYS
                    );


            orderPs.setInt(1, userId);

            orderPs.setDouble(
                    2,
                    totalAmount
            );

            orderPs.setString(
                    3,
                    "Placed"
            );


            orderPs.executeUpdate();


            /* ================= GET ORDER ID ================= */

            generatedKeys =
                    orderPs.getGeneratedKeys();


            int orderId = 0;


            if (generatedKeys.next()) {

                orderId =
                        generatedKeys.getInt(1);
            }


            generatedKeys.close();
            generatedKeys = null;

            orderPs.close();
            orderPs = null;


            if (orderId == 0) {

                throw new Exception(
                        "Unable to generate Order ID."
                );
            }


            /* ================= INSERT ORDER ITEMS ================= */

            String cartItemsSql =
                    "SELECT c.book_id, " +
                    "c.quantity, " +
                    "b.price " +
                    "FROM cart c " +
                    "JOIN books b ON c.book_id = b.book_id " +
                    "WHERE c.user_id = ?";


            cartPs =
                    con.prepareStatement(cartItemsSql);

            cartPs.setInt(1, userId);

            cartRs =
                    cartPs.executeQuery();


            String itemSql =
                    "INSERT INTO order_items " +
                    "(order_id, book_id, quantity, price) " +
                    "VALUES (?, ?, ?, ?)";


            itemPs =
                    con.prepareStatement(itemSql);


            while (cartRs.next()) {

                int bookId =
                        cartRs.getInt("book_id");

                int quantity =
                        cartRs.getInt("quantity");

                double price =
                        cartRs.getDouble("price");


                itemPs.setInt(
                        1,
                        orderId
                );

                itemPs.setInt(
                        2,
                        bookId
                );

                itemPs.setInt(
                        3,
                        quantity
                );

                itemPs.setDouble(
                        4,
                        price
                );


                itemPs.executeUpdate();
            }


            cartRs.close();
            cartRs = null;

            cartPs.close();
            cartPs = null;

            itemPs.close();
            itemPs = null;


            /* ================= UPDATE BOOK STOCK ================= */

            String stockUpdateSql =
                    "UPDATE books b " +
                    "JOIN cart c ON b.book_id = c.book_id " +
                    "SET b.stock = b.stock - c.quantity " +
                    "WHERE c.user_id = ?";


            stockPs =
                    con.prepareStatement(stockUpdateSql);

            stockPs.setInt(1, userId);

            stockPs.executeUpdate();

            stockPs.close();
            stockPs = null;


            /* ================= CLEAR CART ================= */

            String deleteCartSql =
                    "DELETE FROM cart " +
                    "WHERE user_id = ?";


            deletePs =
                    con.prepareStatement(deleteCartSql);

            deletePs.setInt(1, userId);

            deletePs.executeUpdate();

            deletePs.close();
            deletePs = null;


            /* ================= COMMIT ORDER ================= */

            con.commit();


            /* ================= SAVE SESSION DATA ================= */

            session.setAttribute(
                    "lastOrderId",
                    orderId
            );


            session.setAttribute(
                    "lastOrderAmount",
                    totalAmount
            );


            session.setAttribute(
                    "lastPaymentMethod",
                    paymentMethod
            );


            session.setAttribute(
                    "customerName",
                    name
            );


            session.setAttribute(
                    "customerPhone",
                    phone
            );


            session.setAttribute(
                    "customerAddress",
                    address
            );


            /* ================= UPI DATA ================= */

            if ("UPI".equalsIgnoreCase(paymentMethod)) {

                session.setAttribute(
                        "upiId",
                        upiId
                );

            } else {

                session.removeAttribute("upiId");
            }


            /* ================= ORDER SUCCESS ================= */

            response.sendRedirect(
                    "order-success.jsp"
            );


        } catch (Exception e) {

            /* ================= ROLLBACK ================= */

            try {

                if (con != null) {

                    con.rollback();
                }

            } catch (Exception rollbackError) {

                rollbackError.printStackTrace();
            }


            e.printStackTrace();


            /* ================= ERROR PAGE ================= */

            response.setContentType(
                    "text/html;charset=UTF-8"
            );


            response.getWriter().println(

                    "<html>"
                    + "<head>"
                    + "<title>Order Failed</title>"

                    + "<style>"

                    + "body{"
                    + "margin:0;"
                    + "font-family:Arial,sans-serif;"
                    + "background:linear-gradient(135deg,#667eea,#764ba2);"
                    + "min-height:100vh;"
                    + "display:flex;"
                    + "justify-content:center;"
                    + "align-items:center;"
                    + "}"

                    + ".error-box{"
                    + "background:white;"
                    + "padding:40px;"
                    + "border-radius:20px;"
                    + "width:500px;"
                    + "text-align:center;"
                    + "box-shadow:0 15px 40px rgba(0,0,0,.25);"
                    + "}"

                    + ".icon{"
                    + "font-size:60px;"
                    + "}"

                    + "h2{"
                    + "color:#dc3545;"
                    + "margin-bottom:15px;"
                    + "}"

                    + ".message{"
                    + "color:#666;"
                    + "margin-bottom:25px;"
                    + "}"

                    + "a{"
                    + "display:inline-block;"
                    + "padding:12px 25px;"
                    + "background:#667eea;"
                    + "color:white;"
                    + "text-decoration:none;"
                    + "border-radius:25px;"
                    + "}"

                    + "a:hover{"
                    + "background:#4c5fd5;"
                    + "}"

                    + "</style>"

                    + "</head>"

                    + "<body>"

                    + "<div class='error-box'>"

                    + "<div class='icon'>❌</div>"

                    + "<h2>Order Failed</h2>"

                    + "<div class='message'>"
                    + e.getMessage()
                    + "</div>"

                    + "<a href='cart.jsp'>"
                    + "🛒 Back to Cart"
                    + "</a>"

                    + "</div>"

                    + "</body>"

                    + "</html>"
            );


        } finally {

            try {
                if (totalRs != null)
                    totalRs.close();
            } catch (Exception ignored) {}

            try {
                if (totalPs != null)
                    totalPs.close();
            } catch (Exception ignored) {}

            try {
                if (generatedKeys != null)
                    generatedKeys.close();
            } catch (Exception ignored) {}

            try {
                if (orderPs != null)
                    orderPs.close();
            } catch (Exception ignored) {}

            try {
                if (cartRs != null)
                    cartRs.close();
            } catch (Exception ignored) {}

            try {
                if (cartPs != null)
                    cartPs.close();
            } catch (Exception ignored) {}

            try {
                if (itemPs != null)
                    itemPs.close();
            } catch (Exception ignored) {}

            try {
                if (stockPs != null)
                    stockPs.close();
            } catch (Exception ignored) {}

            try {
                if (deletePs != null)
                    deletePs.close();
            } catch (Exception ignored) {}

            try {
                if (con != null)
                    con.close();
            } catch (Exception ignored) {}
        }
    }
}