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

@WebServlet("/EditBookServlet")
public class EditBookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    /* =====================================================
       GET METHOD
       Open existing book details in edit_book.jsp
       ===================================================== */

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

            bookId = Integer.parseInt(bookIdParam);

        } catch (NumberFormatException e) {

            response.sendRedirect("AdminBooksServlet");

            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            String sql =
                    "SELECT book_id, title, author, price, " +
                    "category, stock, description, image " +
                    "FROM books " +
                    "WHERE book_id = ?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, bookId);

            rs = ps.executeQuery();

            if (rs.next()) {

                request.setAttribute(
                        "bookId",
                        rs.getInt("book_id")
                );

                request.setAttribute(
                        "title",
                        rs.getString("title")
                );

                request.setAttribute(
                        "author",
                        rs.getString("author")
                );

                request.setAttribute(
                        "price",
                        rs.getDouble("price")
                );

                request.setAttribute(
                        "category",
                        rs.getString("category")
                );

                request.setAttribute(
                        "stock",
                        rs.getInt("stock")
                );

                request.setAttribute(
                        "description",
                        rs.getString("description")
                );

                request.setAttribute(
                        "image",
                        rs.getString("image")
                );

                request.getRequestDispatcher(
                        "edit_book.jsp"
                ).forward(request, response);

            } else {

                response.sendRedirect("AdminBooksServlet");
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Edit Book Error</h2>"
            );

            response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            try {
                if (rs != null)
                    rs.close();
            } catch (Exception e) {}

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


    /* =====================================================
       POST METHOD
       Update book details
       ===================================================== */

    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        /* ================= ADMIN LOGIN CHECK ================= */

        if (session.getAttribute("adminUsername") == null) {

            response.sendRedirect("admin_login.jsp");

            return;
        }

        /* ================= FORM DATA ================= */

        String bookIdParam =
                request.getParameter("bookId");

        String title =
                request.getParameter("title");

        String author =
                request.getParameter("author");

        String priceParam =
                request.getParameter("price");

        String category =
                request.getParameter("category");

        String stockParam =
                request.getParameter("stock");

        String description =
                request.getParameter("description");

        String image =
                request.getParameter("image");


        /* ================= VALIDATION ================= */

        if (bookIdParam == null ||
            title == null ||
            author == null ||
            priceParam == null ||
            category == null ||
            stockParam == null) {

            response.sendRedirect("AdminBooksServlet");

            return;
        }


        int bookId;

        double price;

        int stock;


        try {

            bookId =
                    Integer.parseInt(bookIdParam);

            price =
                    Double.parseDouble(priceParam);

            stock =
                    Integer.parseInt(stockParam);

        } catch (NumberFormatException e) {

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Invalid book details</h2>"
            );

            response.getWriter().println(
                    "<p>Please enter valid price and stock.</p>"
            );

            return;
        }


        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();


            /* ================= UPDATE BOOK ================= */

            String sql =
                    "UPDATE books SET " +
                    "title = ?, " +
                    "author = ?, " +
                    "price = ?, " +
                    "category = ?, " +
                    "stock = ?, " +
                    "description = ?, " +
                    "image = ? " +
                    "WHERE book_id = ?";


            ps = con.prepareStatement(sql);


            ps.setString(1, title);

            ps.setString(2, author);

            ps.setDouble(3, price);

            ps.setString(4, category);

            ps.setInt(5, stock);

            ps.setString(6, description);

            ps.setString(7, image);

            ps.setInt(8, bookId);


            int rows =
                    ps.executeUpdate();


            /* ================= SUCCESS ================= */

            if (rows > 0) {

                session.setAttribute(
                        "adminMessage",
                        "Book updated successfully!"
                );

            } else {

                session.setAttribute(
                        "adminMessage",
                        "Book could not be updated."
                );
            }


            response.sendRedirect(
                    "AdminBooksServlet"
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Update Book Failed</h2>"
            );

            response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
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
