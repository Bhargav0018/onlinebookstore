<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Orders - Online Book Store</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(
                135deg,
                #667eea,
                #764ba2
            );
        }

        .navbar {
            height: 70px;

            background: rgba(255,255,255,0.15);

            backdrop-filter: blur(12px);

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 50px;

            color: white;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
        }

        .nav-btn {
            color: white;

            text-decoration: none;

            background: rgba(255,255,255,0.2);

            padding: 10px 20px;

            border-radius: 25px;
        }

        .container {
            width: 90%;

            max-width: 1100px;

            margin: 45px auto;
        }

        h1 {
            color: white;

            text-align: center;

            margin-bottom: 30px;
        }

        .orders-box {
            background: white;

            padding: 25px;

            border-radius: 20px;

            box-shadow:
                0 10px 30px
                rgba(0,0,0,0.2);
        }

        table {
            width: 100%;

            border-collapse: collapse;
        }

        th {
            background: #667eea;

            color: white;

            padding: 15px;
        }

        td {
            padding: 15px;

            text-align: center;

            border-bottom: 1px solid #ddd;
        }

        .status {
            display: inline-block;

            padding: 6px 14px;

            border-radius: 20px;

            background: #fff3cd;

            color: #856404;

            font-weight: bold;
        }

        .empty {
            text-align: center;

            color: #777;

            font-size: 20px;

            padding: 40px;
        }

        .shop-btn {
            display: block;

            width: 200px;

            margin: 25px auto 0;

            text-align: center;

            text-decoration: none;

            background: #667eea;

            color: white;

            padding: 12px;

            border-radius: 25px;
        }

    </style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        📚 Online Book Store
    </div>

    <a href="dashboard.jsp" class="nav-btn">
        🏠 Dashboard
    </a>

</div>


<div class="container">

    <h1>
        📦 My Orders
    </h1>

    <div class="orders-box">

        <%

            List<String[]> orders =
                (List<String[]>) request.getAttribute("orders");

            if (orders != null && !orders.isEmpty()) {

        %>

        <table>

            <tr>

                <th>Order ID</th>

                <th>Date</th>

                <th>Total Amount</th>

                <th>Items</th>

                <th>Status</th>

            </tr>

        <%

                for (String[] order : orders) {

        %>

            <tr>

                <td>
                    #<%= order[0] %>
                </td>

                <td>
                    <%= order[1] %>
                </td>

                <td>
                    ₹<%= order[2] %>
                </td>

                <td>
                    <%= order[4] %>
                </td>

                <td>

                    <span class="status">
                        <%= order[3] %>
                    </span>

                </td>

            </tr>

        <%

                }

        %>

        </table>

        <%

            } else {

        %>

            <div class="empty">

                📦 You haven't placed any orders yet.

            </div>

        <%

            }

        %>

        <a href="BookServlet" class="shop-btn">
            📚 Continue Shopping
        </a>

    </div>

</div>

</body>

</html>