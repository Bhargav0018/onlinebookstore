<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Online Book Store - Books</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        /* ================= NAVBAR ================= */

        .navbar {
            height: 70px;

            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(12px);

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 50px;

            color: white;

            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
        }

        .logo {
            font-size: 26px;
            font-weight: bold;
        }

        .nav-links {
            display: flex;
            gap: 15px;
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
            transform: translateY(-2px);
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

        /* ================= BOOK GRID ================= */

        .book-grid {

            display: grid;

            grid-template-columns: repeat(4, 1fr);

            gap: 25px;
        }

        /* ================= BOOK CARD ================= */

        .book-card {

            background: white;

            border-radius: 20px;

            padding: 25px;

            text-align: center;

            min-height: 360px;

            display: flex;
            flex-direction: column;
            justify-content: space-between;

            box-shadow: 0 10px 30px rgba(0,0,0,0.20);

            transition: 0.3s;
        }

        .book-card:hover {
            transform: translateY(-8px);

            box-shadow: 0 15px 35px rgba(0,0,0,0.25);
        }

        /* ================= BOOK TITLE ================= */

        .book-card h2 {

            font-size: 21px;

            color: #333;

            margin-bottom: 12px;
        }

        /* ================= AUTHOR ================= */

        .author {

            color: #666;

            font-size: 16px;

            margin-bottom: 12px;
        }

        /* ================= CATEGORY ================= */

        .category {

            display: inline-block;

            background: #eee;

            color: #555;

            padding: 6px 14px;

            border-radius: 20px;

            font-size: 13px;

            margin-bottom: 12px;
        }

        /* ================= PRICE ================= */

        .price {

            font-size: 24px;

            font-weight: bold;

            color: #667eea;

            margin: 10px 0;
        }

        /* ================= STOCK ================= */

        .stock {

            color: #28a745;

            font-size: 14px;

            margin-bottom: 12px;
        }

        /* ================= DESCRIPTION ================= */

        .description {

            color: #666;

            font-size: 14px;

            line-height: 1.5;

            min-height: 45px;

            margin-bottom: 18px;
        }

        /* ================= CART BUTTON ================= */

        .cart-btn {

            display: block;

            width: 100%;

            padding: 12px;

            background: #667eea;

            color: white;

            text-decoration: none;

            border-radius: 25px;

            font-size: 16px;

            transition: 0.3s;
        }

        .cart-btn:hover {

            background: #4c5fd5;

            transform: scale(1.03);
        }

        /* ================= NO BOOKS ================= */

        .no-books {

            grid-column: 1 / -1;

            text-align: center;

            color: white;

            font-size: 22px;

            padding: 50px;
        }

        /* ================= RESPONSIVE ================= */

        @media(max-width: 1000px) {

            .book-grid {
                grid-template-columns: repeat(2, 1fr);
            }

        }

        @media(max-width: 600px) {

            .book-grid {
                grid-template-columns: 1fr;
            }

            .navbar {

                padding: 0 20px;

                flex-direction: column;

                height: auto;

                padding-top: 15px;

                padding-bottom: 15px;

                gap: 15px;
            }

            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }

            .heading h1 {
                font-size: 30px;
            }

        }
        .wishlist-btn {
    display: block;

    width: 100%;

    padding: 11px;

    margin-top: 10px;

    background: #ff4f81;

    color: white;

    text-decoration: none;

    border-radius: 25px;

    font-size: 16px;

    transition: 0.3s;

    text-align: center;
}

.wishlist-btn:hover {
    background: #e83e70;

    transform: scale(1.02);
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

            <a href="dashboard.jsp" class="nav-btn">
                Dashboard
            </a>

            <a href="cart.jsp" class="nav-btn">
                🛒 My Cart
            </a>

            <a href="login.jsp" class="nav-btn">
                Logout
            </a>

        </div>

    </div>


    <!-- ================= MAIN CONTENT ================= -->

    <div class="container">


        <!-- HEADING -->

        <div class="heading">

            <h1>
                📚 Explore Our Books
            </h1>

            <p>
                Discover your next favorite book
            </p>

        </div>


        <!-- ================= BOOK GRID ================= -->

        <div class="book-grid">


            <%

                List<String[]> books =
                    (List<String[]>) request.getAttribute("books");


                if (books != null && !books.isEmpty()) {


                    for (String[] book : books) {

            %>


            <!-- ================= BOOK CARD ================= -->

            <div class="book-card">


                <!-- BOOK DETAILS -->

                <div>

                    <h2>
                        <%= book[1] %>
                    </h2>


                    <div class="author">
                        ✍️ <%= book[2] %>
                    </div>


                    <div class="category">
                        <%= book[4] %>
                    </div>


                    <div class="price">
                        ₹<%= book[3] %>
                    </div>


                    <div class="stock">
                        📦 Stock: <%= book[5] %>
                    </div>


                    <div class="description">

                        <%= book[6] %>

                    </div>

                </div>


                <!-- ADD TO CART -->


<a href="CartServlet?bookId=<%= book[0] %>"
   class="cart-btn">
    🛒 Add to Cart
</a>
<a href="WishlistServlet?bookId=<%= book[0] %>"
   class="wishlist-btn">
    ❤️ Add to Wishlist
</a>

</form>
            </div>


            <%

                    }

                } else {

            %>


                <div class="no-books">

                    📚 No books available.

                </div>


            <%

                }

            %>


        </div>


    </div>


</body>

</html>