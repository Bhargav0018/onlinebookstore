<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<%
    // Admin login check
    if (session.getAttribute("adminUsername") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }

    List<String[]> users =
        (List<String[]>) request.getAttribute("users");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Registered Users - Admin</title>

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

/* NAVBAR */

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
    text-decoration: none;

    color: white;

    background: rgba(255,255,255,0.2);

    padding: 10px 20px;

    border-radius: 25px;
}

.nav-btn:hover {
    background: rgba(255,255,255,0.35);
}


/* CONTAINER */

.container {
    width: 90%;

    max-width: 1100px;

    margin: 45px auto;
}


/* HEADING */

.heading {
    text-align: center;

    color: white;

    margin-bottom: 30px;
}

.heading h1 {
    font-size: 40px;

    margin-bottom: 10px;
}

.heading p {
    font-size: 17px;
}


/* USER COUNT */

.user-count {

    display: inline-block;

    background: white;

    color: #667eea;

    padding: 10px 20px;

    border-radius: 25px;

    font-weight: bold;

    margin-bottom: 20px;
}


/* TABLE BOX */

.table-box {

    background: white;

    padding: 25px;

    border-radius: 20px;

    box-shadow:
        0 10px 30px
        rgba(0,0,0,0.25);

    overflow-x: auto;
}


/* TABLE */

table {
    width: 100%;

    border-collapse: collapse;
}

th {

    background: #667eea;

    color: white;

    padding: 15px;

    font-size: 15px;
}

td {

    padding: 15px;

    text-align: center;

    border-bottom: 1px solid #ddd;

    color: #444;
}

tr:hover {
    background: #f5f6ff;
}


/* USER ICON */

.user-icon {
    font-size: 25px;
}


/* EMPTY */

.empty {

    text-align: center;

    padding: 40px;

    color: #777;

    font-size: 20px;
}


/* RESPONSIVE */

@media(max-width: 700px) {

    .navbar {
        padding: 0 20px;
    }

    .heading h1 {
        font-size: 30px;
    }

}

</style>

</head>


<body>


<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">
        🔐 Admin Panel
    </div>

    <a href="admin_dashboard.jsp"
       class="nav-btn">

        🏠 Dashboard

    </a>

</div>


<!-- MAIN -->

<div class="container">


    <div class="heading">

        <h1>
            👥 Registered Users
        </h1>

        <p>
            All customers registered in Online Book Store
        </p>

    </div>


    <%

        if (users != null && !users.isEmpty()) {

    %>


        <div class="user-count">

            👥 Total Users:
            <%= users.size() %>

        </div>


        <div class="table-box">

            <table>

                <thead>

                    <tr>

                        <th>
                            ID
                        </th>

                        <th>
                            User
                        </th>

                        <th>
                            Name
                        </th>

                        <th>
                            Email
                        </th>

                        <th>
                            Phone
                        </th>

                    </tr>

                </thead>


                <tbody>

                <%

                    for (String[] user : users) {

                %>

                    <tr>

                        <td>
                            <%= user[0] %>
                        </td>

                        <td class="user-icon">
                            👤
                        </td>

                        <td>
                            <%= user[1] %>
                        </td>

                        <td>
                            <%= user[2] %>
                        </td>

                        <td>
                            <%= user[3] %>
                        </td>

                    </tr>

                <%

                    }

                %>

                </tbody>

            </table>

        </div>


    <%

        } else {

    %>


        <div class="table-box">

            <div class="empty">

                👥 No registered users found.

            </div>

        </div>


    <%

        }

    %>


</div>


</body>

</html>