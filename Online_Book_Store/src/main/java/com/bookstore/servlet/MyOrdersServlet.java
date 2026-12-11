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

@WebServlet("/MyOrdersServlet")
public class MyOrdersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        List<String[]> orders = new ArrayList<>();

        String sql =
            "SELECT o.order_id, o.order_date, " +
            "o.total_amount, o.status, " +
            "COUNT(oi.item_id) AS total_items " +
            "FROM orders o " +
            "LEFT JOIN order_items oi " +
            "ON o.order_id = oi.order_id " +
            "WHERE o.user_id = ? " +
            "GROUP BY o.order_id, o.order_date, " +
            "o.total_amount, o.status " +
            "ORDER BY o.order_date DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] order = new String[5];

                order[0] =
                    String.valueOf(
                        rs.getInt("order_id")
                    );

                order[1] =
                    String.valueOf(
                        rs.getTimestamp("order_date")
                    );

                order[2] =
                    String.valueOf(
                        rs.getDouble("total_amount")
                    );

                order[3] =
                    rs.getString("status");

                order[4] =
                    String.valueOf(
                        rs.getInt("total_items")
                    );

                orders.add(order);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("orders", orders);

            request.getRequestDispatcher(
                "my_orders.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Unable to load orders</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}