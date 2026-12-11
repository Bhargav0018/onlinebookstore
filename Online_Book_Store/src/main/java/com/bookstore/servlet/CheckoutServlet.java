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

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Object userIdObj = session.getAttribute("userId");

        if (userIdObj == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(userIdObj.toString());

        double total = 0;

        String sql =
            "SELECT c.quantity, b.price " +
            "FROM cart c " +
            "JOIN books b ON c.book_id = b.book_id " +
            "WHERE c.user_id = ?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                int quantity = rs.getInt("quantity");

                double price = rs.getDouble("price");

                total += quantity * price;
            }

            rs.close();
            ps.close();
            con.close();

            if (total <= 0) {

                response.sendRedirect("cart.jsp");
                return;
            }

            request.setAttribute("total", total);

            request.getRequestDispatcher(
                "checkout.jsp"
            ).forward(request, response);

        }
        catch(Exception e){

            e.printStackTrace();

            response.getWriter().println(
                "Checkout Error: " + e.getMessage()
            );
        }
    }
}