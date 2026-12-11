<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<%

    if (session.getAttribute("adminUsername") == null) {

        response.sendRedirect("admin_login.jsp");
        return;
    }

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Manage Orders - Admin</title>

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
        linear-gradient(
            135deg,
            #141e30,
            #243b55
        );
}

.navbar {

    height: 70px;

    background: rgba(255,255,255,0.1);

    backdrop-filter: blur(10px);

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 40px;

    color: white;
}

.logo {

    font-size: 24px;

    font-weight: bold;
}

.nav-btn {

    color: white;

    text-decoration: none;

    padding: 10px 20px;

    border-radius: 25px;

    background: rgba(255,255,255,0.2);
}

.container {

    width: 95%;

    max-width: 1250px;

    margin: 40px auto;
}

h1 {

    color: white;

    text-align: center;

    margin-bottom: 30px;
}

.table-box {

    background: white;

    padding: 25px;

    border-radius: 20px;

    box-shadow:
        0 10px 30px
        rgba(0,0,0,0.25);

    overflow-x: auto;
}

table {

    width: 100%;

    border-collapse: collapse;

    min-width: 900px;
}

th {

    background: #243b55;

    color: white;

    padding: 14px;
}

td {

    padding: 13px;

    text-align: center;

    border-bottom: 1px solid #ddd;

    color: #444;
}

.status {

    padding: 6px 12px;

    border-radius: 20px;

    background: #fff3cd;

    color: #856404;

    font-weight: bold;
}

.update-btn {

    background: #667eea;

    color: white;

    border: none;

    padding: 8px 15px;

    border-radius: 20px;

    cursor: pointer;
}

.update-btn:hover {

    background: #4c5fd5;
}

select {

    padding: 8px;

    border-radius: 8px;

    border: 1px solid #ccc;

}

.empty {

    text-align: center;

    padding: 40px;

    color: #777;

    font-size: 20px;
}

</style>

</head>

<body>


<div class="navbar">

    <div class="logo">
        🔐 Admin Panel
    </div>

    <a href="admin_dashboard.jsp"
       class="nav-btn">

        🏠 Dashboard

    </a>

</div>


<div class="container">

    <h1>
        📦 Manage Customer Orders
    </h1>


    <div class="table-box">

        <%

            List<String[]> orders =
                (List<String[]>)
                request.getAttribute("orders");

            if (orders != null &&
                !orders.isEmpty()) {

        %>

        <table>

            <tr>

                <th>Order ID</th>

                <th>Customer</th>

                <th>Email</th>

                <th>Date</th>

                <th>Total</th>

                <th>Status</th>

                <th>Update</th>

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
                    <%= order[2] %>
                </td>

                <td>
                    <%= order[3] %>
                </td>

                <td>
                    ₹<%= order[4] %>
                </td>

                <td>

                    <span class="status">
                        <%= order[5] %>
                    </span>

                </td>

                <td>

                    <form
                        action="UpdateOrderStatusServlet"
                        method="post">

                        <input
                            type="hidden"
                            name="orderId"
                            value="<%= order[0] %>">

                        <select name="status">

                            <option value="Pending"
                                <%= order[5].equals("Pending")
                                ? "selected" : "" %>>
                                Pending
                            </option>

                            <option value="Shipped"
                                <%= order[5].equals("Shipped")
                                ? "selected" : "" %>>
                                Shipped
                            </option>

                            <option value="Delivered"
                                <%= order[5].equals("Delivered")
                                ? "selected" : "" %>>
                                Delivered
                            </option>

                            <option value="Cancelled"
                                <%= order[5].equals("Cancelled")
                                ? "selected" : "" %>>
                                Cancelled
                            </option>

                        </select>

                        <button
                            type="submit"
                            class="update-btn">

                            Update

                        </button>

                    </form>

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

                📦 No orders found.

            </div>

        <%

            }

        %>

    </div>

</div>

</body>

</html>