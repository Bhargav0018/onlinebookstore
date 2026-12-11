<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<%
    if (session.getAttribute("adminUsername") == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }

    List<String[]> books =
        (List<String[]>) request.getAttribute("books");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>All Books - Admin</title>

<style>

/* ================= RESET ================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}


/* ================= BODY ================= */

body {
    min-height: 100vh;

    background:
        linear-gradient(135deg, #141e30, #243b55);

    color: #333;
}


/* ================= NAVBAR ================= */

.navbar {

    min-height: 70px;

    background: rgba(255,255,255,0.10);

    backdrop-filter: blur(10px);

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 40px;

    color: white;
}


.logo {

    font-size: 25px;

    font-weight: bold;
}


.nav-btn {

    color: white;

    text-decoration: none;

    background: rgba(255,255,255,0.20);

    padding: 11px 20px;

    border-radius: 25px;

    transition: 0.3s;
}


.nav-btn:hover {

    background: rgba(255,255,255,0.35);

    transform: translateY(-2px);
}


/* ================= CONTAINER ================= */

.container {

    width: 94%;

    max-width: 1400px;

    margin: 40px auto;
}


/* ================= HEADING ================= */

.heading {

    color: white;

    text-align: center;

    margin-bottom: 30px;
}


.heading h1 {

    font-size: 42px;

    margin-bottom: 10px;
}


.heading p {

    font-size: 18px;
}


/* ================= ADD BUTTON ================= */

.top-btn {

    display: inline-block;

    margin-bottom: 25px;

    padding: 13px 24px;

    background: #667eea;

    color: white;

    text-decoration: none;

    border-radius: 28px;

    font-size: 17px;

    font-weight: 500;

    transition: 0.3s;

    box-shadow:
        0 5px 15px rgba(0,0,0,0.20);
}


.top-btn:hover {

    background: #5369dc;

    transform: translateY(-3px);

    box-shadow:
        0 8px 20px rgba(0,0,0,0.30);
}


/* ================= TABLE BOX ================= */

.table-box {

    background: white;

    padding: 25px;

    border-radius: 22px;

    box-shadow:
        0 15px 35px rgba(0,0,0,0.30);

    overflow-x: auto;
}


/* ================= TABLE ================= */

table {

    width: 100%;

    border-collapse: separate;

    border-spacing: 0;

    min-width: 1050px;
}


/* ================= TABLE HEADER ================= */

th {

    background: #243b55;

    color: white;

    padding: 16px 12px;

    font-size: 16px;

    text-align: center;

    white-space: nowrap;
}


th:first-child {

    border-top-left-radius: 10px;
}


th:last-child {

    border-top-right-radius: 10px;
}


/* ================= TABLE DATA ================= */

td {

    padding: 15px 12px;

    text-align: center;

    border-bottom: 1px solid #e1e1e1;

    color: #444;

    font-size: 16px;

    vertical-align: middle;
}


/* ================= ROW HOVER ================= */

tbody tr:hover {

    background: #f7f8ff;
}


/* ================= COLUMN WIDTHS ================= */

th:nth-child(1),
td:nth-child(1) {

    width: 70px;
}


th:nth-child(2),
td:nth-child(2) {

    width: 330px;

    text-align: left;
}


th:nth-child(3),
td:nth-child(3) {

    width: 190px;

    text-align: left;
}


th:nth-child(4),
td:nth-child(4) {

    width: 120px;
}


th:nth-child(5),
td:nth-child(5) {

    width: 170px;
}


th:nth-child(6),
td:nth-child(6) {

    width: 100px;
}


/* ================= ACTION COLUMN ================= */

th.actions-header {

    width: 230px;
}


td.actions-cell {

    width: 230px;

    padding: 12px 10px;
}


/* ================= ACTION BUTTON GROUP ================= */

.action-buttons {

    display: flex;

    align-items: center;

    justify-content: center;

    gap: 10px;

    flex-wrap: nowrap;
}


/* ================= EDIT BUTTON ================= */

.edit-btn {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    min-width: 95px;

    padding: 10px 15px;

    background: #667eea;

    color: white;

    border-radius: 25px;

    text-decoration: none;

    font-size: 15px;

    font-weight: bold;

    white-space: nowrap;

    transition: 0.3s;

    box-shadow:
        0 4px 10px rgba(102,126,234,0.25);
}


.edit-btn:hover {

    background: #5369dc;

    transform: translateY(-2px);

    box-shadow:
        0 6px 14px rgba(102,126,234,0.35);
}


/* ================= DELETE BUTTON ================= */

.delete-btn {

    display: inline-flex;

    align-items: center;

    justify-content: center;

    min-width: 105px;

    padding: 10px 15px;

    background: #ff4757;

    color: white;

    border-radius: 25px;

    text-decoration: none;

    font-size: 15px;

    font-weight: bold;

    white-space: nowrap;

    transition: 0.3s;

    box-shadow:
        0 4px 10px rgba(255,71,87,0.25);
}


.delete-btn:hover {

    background: #e6394b;

    transform: translateY(-2px);

    box-shadow:
        0 6px 14px rgba(255,71,87,0.35);
}


/* ================= EMPTY ================= */

.empty {

    text-align: center;

    padding: 60px 20px;

    color: #777;

    font-size: 21px;
}


/* ================= RESPONSIVE ================= */

@media(max-width: 900px) {

    .navbar {

        padding: 0 20px;
    }

    .logo {

        font-size: 21px;
    }

    .heading h1 {

        font-size: 34px;
    }

    .container {

        width: 96%;
    }

    .table-box {

        padding: 15px;
    }

}


/* ================= MOBILE ================= */

@media(max-width: 600px) {

    .navbar {

        flex-direction: column;

        justify-content: center;

        gap: 10px;

        padding: 15px;

    }

    .heading h1 {

        font-size: 30px;
    }

    .heading p {

        font-size: 15px;
    }

    .top-btn {

        width: 100%;

        text-align: center;
    }

}


/* ================= SCROLLBAR ================= */

.table-box::-webkit-scrollbar {

    height: 10px;
}


.table-box::-webkit-scrollbar-track {

    background: #eeeeee;

    border-radius: 10px;
}


.table-box::-webkit-scrollbar-thumb {

    background: #667eea;

    border-radius: 10px;
}


</style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<div class="navbar">

    <div class="logo">
        🔐 Admin Panel
    </div>

    <a href="admin_dashboard.jsp"
       class="nav-btn">

        🏠 Dashboard

    </a>

</div>



<!-- ================= MAIN CONTAINER ================= -->

<div class="container">


    <!-- ================= HEADING ================= -->

    <div class="heading">

        <h1>📚 All Books</h1>

        <p>Manage books in your store</p>

    </div>



    <!-- ================= ADD BOOK ================= -->

    <a href="admin_books.jsp"
       class="top-btn">

        ➕ Add New Book

    </a>



    <!-- ================= TABLE ================= -->

    <div class="table-box">


<%

if (books != null && !books.isEmpty()) {

%>


<table>

    <thead>

        <tr>

            <th>ID</th>

            <th>Title</th>

            <th>Author</th>

            <th>Price</th>

            <th>Category</th>

            <th>Stock</th>

            <th class="actions-header">
                Actions
            </th>

        </tr>

    </thead>


    <tbody>


<%

for (String[] book : books) {

%>


        <tr>


            <!-- ================= ID ================= -->

            <td>

                <%= book[0] %>

            </td>



            <!-- ================= TITLE ================= -->

            <td>

                <%= book[1] %>

            </td>



            <!-- ================= AUTHOR ================= -->

            <td>

                <%= book[2] %>

            </td>



            <!-- ================= PRICE ================= -->

            <td>

                ₹<%= book[3] %>

            </td>



            <!-- ================= CATEGORY ================= -->

            <td>

                <%= book[4] %>

            </td>



            <!-- ================= STOCK ================= -->

            <td>

                <%= book[5] %>

            </td>



            <!-- ================= ACTIONS ================= -->

            <td class="actions-cell">


                <div class="action-buttons">


                    <!-- EDIT -->

                    <a
                        href="EditBookServlet?bookId=<%= book[0] %>"
                        class="edit-btn">

                        ✏️ Edit

                    </a>



                    <!-- DELETE -->

                    <a
                        href="DeleteBookServlet?bookId=<%= book[0] %>"
                        class="delete-btn"

                        onclick="return confirm('Are you sure you want to delete this book?');">

                        🗑️ Delete

                    </a>


                </div>


            </td>


        </tr>


<%

}

%>


    </tbody>

</table>


<%

} else {

%>


<div class="empty">

    📚 No books available.

</div>


<%

}

%>


    </div>


</div>


</body>

</html>