<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.bookstore.util.DBConnection" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>My Wishlist - Online Book Store</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {

    min-height: 100vh;

    background:
    linear-gradient(135deg,#667eea,#764ba2);

}

/* ================= NAVBAR ================= */

.navbar {

    height: 70px;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 50px;

    color: white;

    background: rgba(255,255,255,0.15);

    backdrop-filter: blur(12px);

}

.logo {

    font-size: 26px;

    font-weight: bold;

}

.nav-links {

    display: flex;

    gap: 12px;

}

.nav-btn {

    text-decoration: none;

    color: white;

    padding: 10px 20px;

    border-radius: 25px;

    background: rgba(255,255,255,0.20);

    transition: 0.3s;

}

.nav-btn:hover {

    background: rgba(255,255,255,0.35);

}

/* ================= CONTAINER ================= */

.container {

    width: 90%;

    max-width: 1200px;

    margin: 40px auto;

}

/* ================= HEADING ================= */

.heading {

    text-align: center;

    color: white;

    margin-bottom: 35px;

}

.heading h1 {

    font-size: 40px;

    margin-bottom: 10px;

}

.heading p {

    font-size: 18px;

}

/* ================= GRID ================= */

.wishlist-grid {

    display: grid;

    grid-template-columns: repeat(4,1fr);

    gap: 25px;

}

/* ================= BOOK CARD ================= */

.book-card {

    background: white;

    border-radius: 20px;

    padding: 25px;

    text-align: center;

    box-shadow:
        0 10px 30px rgba(0,0,0,0.20);

    transition: 0.3s;

}

.book-card:hover {

    transform: translateY(-8px);

}

.book-card h2 {

    font-size: 21px;

    color: #333;

    margin-bottom: 8px;

}

.author {

    color: #666;

    margin-bottom: 10px;

}

.category {

    display: inline-block;

    background: #eeeeee;

    color: #555;

    padding: 5px 12px;

    border-radius: 15px;

    font-size: 13px;

    margin-bottom: 10px;

}

.price {

    font-size: 23px;

    font-weight: bold;

    color: #667eea;

    margin: 10px 0;

}

.stock {

    color: #28a745;

    font-size: 14px;

    margin-bottom: 15px;

}

.description {

    color: #666;

    font-size: 14px;

    line-height: 1.4;

    min-height: 45px;

    margin-bottom: 18px;

}

/* ================= BUTTON GROUP ================= */

.button-group {

    display: flex;

    flex-direction: column;

    gap: 10px;

}

/* ADD TO CART */

.cart-btn {

    display: block;

    width: 100%;

    padding: 12px;

    background: #667eea;

    color: white;

    text-decoration: none;

    border-radius: 25px;

    font-size: 15px;

    transition: 0.3s;

}

.cart-btn:hover {

    background: #4c5fd5;

    transform: translateY(-2px);

}

/* REMOVE */

.remove-btn {

    display: block;

    width: 100%;

    padding: 11px;

    background: #ff4d6d;

    color: white;

    text-decoration: none;

    border-radius: 25px;

    font-size: 14px;

    transition: 0.3s;

}

.remove-btn:hover {

    background: #e63956;

    transform: translateY(-2px);

}

/* ================= EMPTY ================= */

.empty {

    background: white;

    padding: 60px;

    border-radius: 20px;

    text-align: center;

    font-size: 22px;

    color: #666;

    box-shadow:
        0 10px 30px rgba(0,0,0,0.20);

}

.empty-icon {

    font-size: 70px;

    margin-bottom: 15px;

}

/* ================= RESPONSIVE ================= */

@media(max-width:1000px) {

    .wishlist-grid {

        grid-template-columns: repeat(2,1fr);

    }

}

@media(max-width:600px) {

    .wishlist-grid {

        grid-template-columns: 1fr;

    }

    .navbar {

        padding: 0 20px;

    }

    .nav-links {

        gap: 5px;

    }

    .nav-btn {

        padding: 8px 12px;

    }

}

</style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<div class="navbar">

    <div class="logo">

        📚 Online Book Store

    </div>


    <div class="nav-links">

        <a href="dashboard.jsp"
           class="nav-btn">

            Dashboard

        </a>


        <a href="BookServlet"
           class="nav-btn">

            📚 Books

        </a>


        <a href="cart.jsp"
           class="nav-btn">

            🛒 My Cart

        </a>

    </div>

</div>


<!-- ================= MAIN ================= -->

<div class="container">


    <div class="heading">

        <h1>❤️ My Wishlist</h1>

        <p>

            Your favorite books are saved here

        </p>

    </div>


<%

/* ================= LOGIN CHECK ================= */

Object userObject =
        session.getAttribute("userId");


if (userObject == null) {

%>


    <div class="empty">

        <div class="empty-icon">

            🔐

        </div>

        Please login to view your wishlist.

    </div>


<%

} else {


    int userId =
        Integer.parseInt(
            userObject.toString()
        );


    Connection con = null;

    PreparedStatement ps = null;

    ResultSet rs = null;

    boolean hasBooks = false;


    try {


        con =
            DBConnection.getConnection();


        /* ================= GET WISHLIST ================= */

        String sql =

            "SELECT w.wishlist_id, " +

            "w.book_id, " +

            "b.title, " +

            "b.author, " +

            "b.price, " +

            "b.category, " +

            "b.stock, " +

            "b.description " +

            "FROM wishlist w " +

            "JOIN books b " +

            "ON w.book_id = b.book_id " +

            "WHERE w.user_id = ? " +

            "ORDER BY w.wishlist_id DESC";


        ps =
            con.prepareStatement(sql);


        ps.setInt(1,userId);


        rs =
            ps.executeQuery();

%>


<div class="wishlist-grid">


<%

while(rs.next()) {


    hasBooks = true;


    /* ================= BOOK DETAILS ================= */

    int bookId =
        rs.getInt("book_id");


    String title =
        rs.getString("title");


    String author =
        rs.getString("author");


    double price =
        rs.getDouble("price");


    String category =
        rs.getString("category");


    int stock =
        rs.getInt("stock");


    String description =
        rs.getString("description");

%>


<!-- ================= BOOK CARD ================= -->

<div class="book-card">


    <h2>

        <%= title %>

    </h2>


    <div class="author">

        ✍️ <%= author %>

    </div>


    <div class="category">

        <%= category %>

    </div>


    <div class="price">

        ₹<%= price %>

    </div>


    <div class="stock">

        📦 Stock: <%= stock %>

    </div>


    <div class="description">

        <%= description %>

    </div>


    <!-- ================= BUTTONS ================= -->

    <div class="button-group">


        <!-- ADD TO CART -->

        <a
            href="CartServlet?bookId=<%= bookId %>"
            class="cart-btn">

            🛒 Add to Cart

        </a>


        <!-- REMOVE FROM WISHLIST -->

        <a
            href="RemoveWishlistServlet?bookId=<%= bookId %>"
            class="remove-btn">

            💔 Remove from Wishlist

        </a>


    </div>


</div>


<%

}

%>


</div>


<%

/* ================= EMPTY WISHLIST ================= */

if(!hasBooks) {

%>


    <div class="empty">

        <div class="empty-icon">

            ❤️

        </div>

        <h2>

            Your Wishlist is Empty

        </h2>

        <p style="margin-top:10px;">

            Add your favorite books to your wishlist.

        </p>

    </div>


<%

}


} catch(Exception e) {

%>


    <div class="empty">

        <div class="empty-icon">

            ⚠️

        </div>

        <h3>

            Unable to load wishlist

        </h3>

        <p style="margin-top:10px;">

            <%= e.getMessage() %>

        </p>

    </div>


<%

} finally {


    try {

        if(rs != null)
            rs.close();

    } catch(Exception e) {}


    try {

        if(ps != null)
            ps.close();

    } catch(Exception e) {}


    try {

        if(con != null)
            con.close();

    } catch(Exception e) {}

}

}

%>


</div>


</body>

</html>