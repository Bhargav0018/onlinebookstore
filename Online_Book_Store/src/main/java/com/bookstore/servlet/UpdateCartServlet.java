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

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
            request.getSession();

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


        String action =
            request.getParameter("action");

        String cartIdString =
            request.getParameter("cartId");


        if (cartIdString == null) {

            response.sendRedirect("cart.jsp");
            return;
        }


        int cartId =
            Integer.parseInt(cartIdString);


        Connection con = null;


        try {

            con =
                DBConnection.getConnection();


            /*
             * First verify that this cart item
             * belongs to the logged-in user.
             */

            String checkSql =
                "SELECT quantity " +
                "FROM cart " +
                "WHERE cart_id = ? " +
                "AND user_id = ?";


            PreparedStatement checkPs =
                con.prepareStatement(checkSql);


            checkPs.setInt(1, cartId);

            checkPs.setInt(2, userId);


            ResultSet rs =
                checkPs.executeQuery();


            if (!rs.next()) {

                rs.close();

                checkPs.close();

                response.sendRedirect("cart.jsp");

                return;
            }


            int quantity =
                rs.getInt("quantity");


            rs.close();

            checkPs.close();


            /* ================= INCREASE ================= */

            if ("increase".equals(action)) {


                String sql =
                    "UPDATE cart " +
                    "SET quantity = quantity + 1 " +
                    "WHERE cart_id = ? " +
                    "AND user_id = ?";


                PreparedStatement ps =
                    con.prepareStatement(sql);


                ps.setInt(1, cartId);

                ps.setInt(2, userId);


                ps.executeUpdate();

                ps.close();

            }


            /* ================= DECREASE ================= */

            else if ("decrease".equals(action)) {


                if (quantity > 1) {


                    String sql =
                        "UPDATE cart " +
                        "SET quantity = quantity - 1 " +
                        "WHERE cart_id = ? " +
                        "AND user_id = ?";


                    PreparedStatement ps =
                        con.prepareStatement(sql);


                    ps.setInt(1, cartId);

                    ps.setInt(2, userId);


                    ps.executeUpdate();

                    ps.close();


                } else {


                    String sql =
                        "DELETE FROM cart " +
                        "WHERE cart_id = ? " +
                        "AND user_id = ?";


                    PreparedStatement ps =
                        con.prepareStatement(sql);


                    ps.setInt(1, cartId);

                    ps.setInt(2, userId);


                    ps.executeUpdate();

                    ps.close();

                }

            }


            /* ================= REMOVE ================= */

            else if ("remove".equals(action)) {


                String sql =
                    "DELETE FROM cart " +
                    "WHERE cart_id = ? " +
                    "AND user_id = ?";


                PreparedStatement ps =
                    con.prepareStatement(sql);


                ps.setInt(1, cartId);

                ps.setInt(2, userId);


                ps.executeUpdate();

                ps.close();

            }


            con.close();


            response.sendRedirect("cart.jsp");


        }
        catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                "<h2>Cart Update Error</h2>"
            );

            response.getWriter().println(
                "<p>" +
                e.getMessage() +
                "</p>"
            );
        }

    }

}
