<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Book Store - Dashboard</title>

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

        .navbar {
            height: 70px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 50px;
            color: white;
        }

        .logo {
            font-size: 26px;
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
            padding: 50px;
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

        .welcome p {
            font-size: 18px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            max-width: 1100px;
            margin: auto;
        }

        .card {
            background: rgba(255,255,255,0.95);
            padding: 35px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-10px);
        }

        .icon {
            font-size: 50px;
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
            background: #667eea;
            color: white;
            padding: 11px 25px;
            border-radius: 25px;
        }

        .btn:hover {
            background: #4c5fd5;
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
        <div class="logo">📚 Online Book Store</div>

        <a href="login.jsp" class="logout">Logout</a>
    </div>

    <div class="container">

        <div class="welcome">
            <h1>Welcome to Online Book Store 📖</h1>
            <p>Explore, search and purchase your favorite books</p>
        </div>

        <div class="cards">

            <div class="card">
                <div class="icon">📚</div>
                <h2>Browse Books</h2>
                <p>Explore our collection of books.</p>
                <a href="BookServlet" class="btn">View Books</a>
            </div>

            <div class="card">
                <div class="icon">🔍</div>
                <h2>Search Books</h2>
                <p>Find your favorite books easily.</p>
                <a href="search.jsp" class="btn">Search</a>
            </div>

            <div class="card">
                <div class="icon">🛒</div>
                <h2>My Cart</h2>
                <p>View books added to your cart.</p>
                <a href="cart.jsp" class="btn">View Cart</a>
            </div>

            <div class="card">
                <div class="icon">📦</div>
                <h2>My Orders</h2>
                <p>Check your previous orders.</p>
                <a href="MyOrdersServlet" class="btn">
    View Orders
</a>
            </div>

            <div class="card">
                <div class="icon">👤</div>
                <h2>My Profile</h2>
                <p>View and manage your account.</p>
                <a href="profile.jsp" class="btn">Profile</a>
            </div>

            <div class="card">
                <div class="icon">❤️</div>
                <h2>Wishlist</h2>
                <p>View your favorite books.</p>
                <a href="wishlist.jsp" class="btn">Wishlist</a>
            </div>

        </div>

    </div>

</body>
</html>