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

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        List<String[]> books = new ArrayList<>();

        String sql = "SELECT * FROM books " +
                     "WHERE title LIKE ? OR author LIKE ?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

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
            request.setAttribute("keyword", keyword);

            request.getRequestDispatcher("search-results.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Search Error: " + e.getMessage() + "</h2>"
            );
        }
    }
}