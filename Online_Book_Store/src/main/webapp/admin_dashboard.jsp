<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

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

<title>Admin Dashboard</title>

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

    justify-content: space-between;

    align-items: center;

    padding: 0 50px;

    color: white;
}

.logo {
    font-size: 25px;
    font-weight: bold;
}

.logout {

    text-decoration: none;

    color: white;

    background: #ff4757;

    padding: 10px 20px;

    border-radius: 25px;
}

.container {

    width: 90%;

    max-width: 1200px;

    margin: 50px auto;
}

.welcome {

    color: white;

    text-align: center;

    margin-bottom: 40px;
}

.welcome h1 {

    font-size: 40px;

    margin-bottom: 10px;
}

.cards {

    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 25px;
}

.card {

    background: white;

    padding: 35px;

    border-radius: 20px;

    text-align: center;

    box-shadow:
        0 10px 30px
        rgba(0,0,0,0.25);

    transition: 0.3s;
}

.card:hover {
    transform: translateY(-8px);
}

.icon {

    font-size: 55px;

    margin-bottom: 15px;
}

.card h2 {

    color: #333;

    margin-bottom: 10px;
}

.card p {

    color: #666;

    margin-bottom: 20px;
}

.btn {

    display: inline-block;

    text-decoration: none;

    background: #243b55;

    color: white;

    padding: 11px 25px;

    border-radius: 25px;
}

.btn:hover {
    background: #141e30;
}

@media(max-width: 800px) {

    .cards {
        grid-template-columns: 1fr;
    }

}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        🔐 Admin Panel
    </div>

    <a href="admin_login.jsp"
       class="logout">
        Logout
    </a>

</div>


<div class="container">

    <div class="welcome">

        <h1>
            Welcome, Admin 👋
        </h1>

        <p>
            Manage your Online Book Store
        </p>

    </div>


    <div class="cards">

        <div class="card">

            <div class="icon">
                📦
            </div>

            <h2>
                Manage Orders
            </h2>

            <p>
                View and update customer orders.
            </p>

            <a href="AdminOrdersServlet"
               class="btn">
                View Orders
            </a>

        </div>


        <div class="card">

            <div class="icon">
                📚
            </div>

            <h2>
                Manage Books
            </h2>

            <p>
                Add and manage books.
            </p>

                    <a href="AdminBooksServlet" class="btn">
    Manage Books
</a>

        </div>
        

        <div class="card">

            <div class="icon">
                👥
            </div>

            <h2>
                Users
            </h2>

            <p>
                View registered customers.
            </p>

            <a href="UsersServlet" class="btn">
                View Users
            </a>

        </div>

    </div>

</div>

</body>

</html>