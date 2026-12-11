<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<%@ page import="com.bookstore.util.DBConnection" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>My Cart - Online Book Store</title>


<style>

/* ================= GENERAL ================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}


body {

    min-height: 100vh;

    background:
    linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );

    padding-bottom: 50px;
}


/* ================= NAVBAR ================= */

.navbar {

    height: 70px;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 50px;

    color: white;

    background:
    rgba(255,255,255,0.15);

    backdrop-filter: blur(12px);

    box-shadow:
    0 5px 20px rgba(0,0,0,0.15);
}


.logo {

    font-size: 26px;

    font-weight: bold;
}


.nav-links {

    display: flex;

    gap: 10px;
}


.nav-btn {

    text-decoration: none;

    color: white;

    padding: 10px 20px;

    border-radius: 25px;

    background:
    rgba(255,255,255,0.20);

    transition: 0.3s;
}


.nav-btn:hover {

    background:
    rgba(255,255,255,0.35);

    transform: translateY(-2px);
}


/* ================= CONTAINER ================= */

.container {

    width: 92%;

    max-width: 1150px;

    margin: 40px auto;
}


/* ================= HEADING ================= */

h1 {

    text-align: center;

    color: white;

    margin-bottom: 30px;

    font-size: 40px;
}


/* ================= CART BOX ================= */

.cart-container {

    background: white;

    border-radius: 22px;

    padding: 30px;

    box-shadow:
    0 15px 40px rgba(0,0,0,0.22);
}


/* ================= TABLE ================= */

.table-wrapper {

    overflow-x: auto;
}


table {

    width: 100%;

    border-collapse: collapse;

    min-width: 750px;
}


th {

    background:
    linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );

    color: white;

    padding: 16px;

    text-align: center;

    font-size: 15px;
}


td {

    padding: 17px 12px;

    text-align: center;

    border-bottom:
    1px solid #e5e5e5;

    color: #444;
}


tr:hover td {

    background: #f8f9ff;
}


/* ================= BOOK NAME ================= */

.book-name {

    font-weight: bold;

    color: #333;

    font-size: 16px;
}


.author {

    color: #777;

    font-size: 14px;

    margin-top: 5px;
}


/* ================= PRICE ================= */

.price {

    color: #667eea;

    font-weight: bold;

    font-size: 17px;
}


/* ================= QUANTITY ================= */

.quantity-box {

    display: flex;

    justify-content: center;

    align-items: center;

    gap: 8px;
}


.quantity-btn {

    width: 32px;

    height: 32px;

    border: none;

    border-radius: 50%;

    background: #667eea;

    color: white;

    font-size: 18px;

    cursor: pointer;

    text-decoration: none;

    display: flex;

    align-items: center;

    justify-content: center;

    transition: 0.2s;
}


.quantity-btn:hover {

    background: #4c5fd5;

    transform: scale(1.08);
}


.quantity {

    min-width: 35px;

    font-weight: bold;

    font-size: 16px;
}


/* ================= REMOVE BUTTON ================= */

.remove-btn {

    display: inline-block;

    padding: 8px 15px;

    background: #ff4d4d;

    color: white;

    text-decoration: none;

    border-radius: 20px;

    font-size: 13px;

    transition: 0.3s;
}


.remove-btn:hover {

    background: #d93636;

    transform: scale(1.05);
}


/* ================= EMPTY CART ================= */

.empty {

    text-align: center;

    padding: 60px 20px;

    color: #666;
}


.empty-icon {

    font-size: 70px;

    margin-bottom: 15px;
}


.empty h2 {

    color: #444;

    margin-bottom: 10px;
}


.empty p {

    color: #777;

    margin-bottom: 25px;
}


.browse-btn {

    display: inline-block;

    padding: 12px 28px;

    background: #667eea;

    color: white;

    text-decoration: none;

    border-radius: 25px;

    font-weight: bold;

    transition: 0.3s;
}


.browse-btn:hover {

    background: #4c5fd5;

    transform: translateY(-2px);
}


/* ================= CART SUMMARY ================= */

.cart-summary {

    margin-top: 30px;

    padding-top: 25px;

    border-top:
    2px solid #eee;

    display: flex;

    justify-content: flex-end;
}


.summary-box {

    width: 350px;

    background: #f7f8ff;

    padding: 22px;

    border-radius: 15px;

    border:
    1px solid #e5e7ff;
}


.summary-row {

    display: flex;

    justify-content: space-between;

    margin-bottom: 15px;

    color: #555;

    font-size: 16px;
}


.summary-row.total-row {

    border-top:
    1px solid #ddd;

    padding-top: 15px;

    margin-top: 10px;

    font-size: 23px;

    font-weight: bold;

    color: #333;
}


.grand-total {

    color: #667eea;
}


/* ================= CHECKOUT BUTTON ================= */

.checkout-btn {

    display: block;

    width: 100%;

    text-align: center;

    padding: 14px;

    margin-top: 20px;

    background:
    linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );

    color: white;

    text-decoration: none;

    border-radius: 30px;

    font-size: 17px;

    font-weight: bold;

    transition: 0.3s;

    box-shadow:
    0 5px 15px rgba(102,126,234,0.3);
}


.checkout-btn:hover {

    transform: translateY(-3px);

    box-shadow:
    0 8px 20px rgba(102,126,234,0.4);
}


/* ================= CONTINUE SHOPPING ================= */

.continue-shopping {

    display: block;

    text-align: center;

    margin-top: 15px;

    color: #667eea;

    text-decoration: none;

    font-size: 14px;
}


.continue-shopping:hover {

    text-decoration: underline;
}


/* ================= RESPONSIVE ================= */

@media(max-width: 700px) {

    .navbar {

        height: auto;

        padding: 15px 20px;

        flex-direction: column;

        gap: 15px;
    }


    .nav-links {

        flex-wrap: wrap;

        justify-content: center;
    }


    .container {

        width: 95%;
    }


    .cart-container {

        padding: 15px;
    }


    h1 {

        font-size: 30px;
    }


    .cart-summary {

        justify-content: center;
    }


    .summary-box {

        width: 100%;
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


        <a href="login.jsp"
           class="nav-btn">

            Logout

        </a>


    </div>


</div>



<!-- ================= MAIN ================= -->

<div class="container">


    <h1>

        🛒 My Cart

    </h1>


    <div class="cart-container">


<%

    /* ================= GET USER ================= */

    Object userObject =
        session.getAttribute("userId");


    if (userObject == null) {

%>


        <!-- ================= NOT LOGGED IN ================= -->

        <div class="empty">

            <div class="empty-icon">
                🔐
            </div>

            <h2>
                Please Login
            </h2>

            <p>
                Login to view your shopping cart.
            </p>

            <a href="login.jsp"
               class="browse-btn">

                🔐 Login

            </a>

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


        double grandTotal = 0;

        int totalItems = 0;

        boolean hasItems = false;


        try {


            /* ================= DATABASE CONNECTION ================= */

            con =
                DBConnection.getConnection();


            /* ================= GET CART ================= */

            String sql =

                "SELECT " +

                "c.cart_id, " +

                "c.book_id, " +

                "b.title, " +

                "b.author, " +

                "b.price, " +

                "c.quantity, " +

                "(b.price * c.quantity) AS subtotal " +

                "FROM cart c " +

                "JOIN books b " +

                "ON c.book_id = b.book_id " +

                "WHERE c.user_id = ? " +

                "ORDER BY c.cart_id DESC";


            ps =
                con.prepareStatement(sql);


            ps.setInt(1, userId);


            rs =
                ps.executeQuery();


%>


        <div class="table-wrapper">


        <table>


            <thead>

                <tr>

                    <th>
                        📖 Book
                    </th>

                    <th>
                        ✍️ Author
                    </th>

                    <th>
                        💰 Price
                    </th>

                    <th>
                        🔢 Quantity
                    </th>

                    <th>
                        💵 Total
                    </th>

                    <th>
                        ⚙️ Action
                    </th>

                </tr>

            </thead>


            <tbody>


<%


            while (rs.next()) {


                hasItems = true;


                int cartId =
                    rs.getInt("cart_id");


                int bookId =
                    rs.getInt("book_id");


                String title =
                    rs.getString("title");


                String author =
                    rs.getString("author");


                double price =
                    rs.getDouble("price");


                int quantity =
                    rs.getInt("quantity");


                double subtotal =
                    rs.getDouble("subtotal");


                grandTotal += subtotal;


                totalItems += quantity;


%>


                <tr>


                    <!-- BOOK -->

                    <td>

                        <div class="book-name">

                            📖
                            <%= title %>

                        </div>

                    </td>


                    <!-- AUTHOR -->

                    <td>

                        <div class="author">

                            <%= author %>

                        </div>

                    </td>


                    <!-- PRICE -->

                    <td class="price">

                        ₹<%= String.format(
                            "%.2f",
                            price
                        ) %>

                    </td>


                    <!-- QUANTITY -->

                    <td>


                        <div class="quantity-box">


                            <a href="UpdateCartServlet?action=decrease&cartId=<%= cartId %>"
                               class="quantity-btn">

                                −

                            </a>


                            <span class="quantity">

                                <%= quantity %>

                            </span>


                            <a href="UpdateCartServlet?action=increase&cartId=<%= cartId %>"
                               class="quantity-btn">

                                +

                            </a>


                        </div>


                    </td>


                    <!-- SUBTOTAL -->

                    <td class="price">

                        ₹<%= String.format(
                            "%.2f",
                            subtotal
                        ) %>

                    </td>


                    <!-- REMOVE -->

                    <td>

                        <a href="UpdateCartServlet?action=remove&cartId=<%= cartId %>"
                           class="remove-btn"
                           onclick="return confirm('Remove this book from your cart?');">

                            🗑️ Remove

                        </a>

                    </td>


                </tr>


<%

            }


%>


            </tbody>


        </table>


        </div>


<%


            /* ================= EMPTY CART ================= */


            if (!hasItems) {


%>


        <div class="empty">

            <div class="empty-icon">
                🛒
            </div>

            <h2>
                Your Cart is Empty
            </h2>

            <p>
                Looks like you haven't added any books yet.
            </p>

            <a href="BookServlet"
               class="browse-btn">

                📚 Browse Books

            </a>

        </div>


<%

            } else {


%>


        <!-- ================= CART SUMMARY ================= -->


        <div class="cart-summary">


            <div class="summary-box">


                <div class="summary-row">

                    <span>
                        Total Items
                    </span>

                    <strong>
                        <%= totalItems %>
                    </strong>

                </div>


                <div class="summary-row">

                    <span>
                        Delivery
                    </span>

                    <strong>
                        FREE
                    </strong>

                </div>


                <div class="summary-row total-row">

                    <span>
                        Grand Total
                    </span>

                    <span class="grand-total">

                        ₹<%= String.format(
                            "%.2f",
                            grandTotal
                        ) %>

                    </span>

                </div>


                <!-- CHECKOUT -->

                <a href="checkout.jsp"
                   class="checkout-btn">

                    🛍️ Proceed to Checkout

                </a>


                <a href="BookServlet"
                   class="continue-shopping">

                    ← Continue Shopping

                </a>


            </div>


        </div>


<%

            }


        }


        catch (Exception e) {


%>


        <div class="empty">

            <div class="empty-icon">
                ⚠️
            </div>

            <h2>
                Something went wrong
            </h2>

            <p style="color:red;">

                <%= e.getMessage() %>

            </p>

        </div>


<%

        }


        finally {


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

%>


    </div>


</div>


</body>

</html>