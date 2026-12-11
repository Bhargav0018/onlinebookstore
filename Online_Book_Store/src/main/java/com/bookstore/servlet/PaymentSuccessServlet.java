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

@WebServlet("/PaymentSuccessServlet")
public class PaymentSuccessServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession();

        Object orderObj =
            session.getAttribute("order_id");

        if(orderObj == null){

            response.sendRedirect("dashboard.jsp");
            return;
        }

        int orderId =
            Integer.parseInt(
                orderObj.toString()
            );

        try{

            Connection con =
                DBConnection.getConnection();


            String sql =
                "UPDATE orders " +
                "SET status = ? " +
                "WHERE order_id = ?";


            PreparedStatement ps =
                con.prepareStatement(sql);


            ps.setString(
                1,
                "Confirmed"
            );

            ps.setInt(
                2,
                orderId
            );


            ps.executeUpdate();

            ps.close();

            con.close();


            response.sendRedirect(
                "order-success.jsp"
            );

        }
        catch(Exception e){

            e.printStackTrace();

            response.getWriter().println(
                "Payment Error: " +
                e.getMessage()
            );
        }
    }
}