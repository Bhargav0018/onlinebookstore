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

@WebServlet("/AdminOrdersServlet")
public class AdminOrdersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminUsername") == null) {

            response.sendRedirect("admin_login.jsp");
            return;
        }

        List<String[]> orders = new ArrayList<>();

        String sql =
            "SELECT o.order_id, u.name, u.email, " +
            "o.order_date, o.total_amount, o.status " +
            "FROM orders o " +
            "JOIN users u ON o.user_id = u.user_id " +
            "ORDER BY o.order_date DESC";

        try {

            Connection con =
                DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ResultSet rs =
                ps.executeQuery();

            while (rs.next()) {

                String[] order = new String[6];

                order[0] =
                    String.valueOf(
                        rs.getInt("order_id")
                    );

                order[1] =
                    rs.getString("name");

                order[2] =
                    rs.getString("email");

                order[3] =
                    String.valueOf(
                        rs.getTimestamp("order_date")
                    );

                order[4] =
                    String.valueOf(
                        rs.getDouble("total_amount")
                    );

                order[5] =
                    rs.getString("status");

                orders.add(order);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute(
                "orders",
                orders
            );

            request.getRequestDispatcher(
                "admin_orders.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Error loading orders</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}