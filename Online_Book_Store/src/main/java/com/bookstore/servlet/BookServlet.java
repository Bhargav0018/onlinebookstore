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

import com.bookstore.util.DBConnection;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> books = new ArrayList<>();

        String sql = "SELECT book_id, title, author, price, category, stock, description, image FROM books";

        try {

            Connection con = DBConnection.getConnection();

            if (con == null) {
                throw new Exception("Database connection failed");
            }

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] book = new String[8];

                book[0] = String.valueOf(rs.getInt("book_id"));
                book[1] = rs.getString("title");
                book[2] = rs.getString("author");
                book[3] = String.valueOf(rs.getDouble("price"));
                book[4] = rs.getString("category");
                book[5] = String.valueOf(rs.getInt("stock"));
                book[6] = rs.getString("description");
                book[7] = rs.getString("image");

                books.add(book);
            }

            rs.close();
            ps.close();
            con.close();

            request.setAttribute("books", books);

            request.getRequestDispatcher("books.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                "<h2>Book Loading Error</h2>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}