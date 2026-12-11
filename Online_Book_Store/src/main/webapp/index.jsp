<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Online Book Store</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f5f7fb;
        }

        .navbar {
            background: #1e293b;
            padding: 18px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: white;
            font-size: 26px;
            font-weight: bold;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
            font-size: 16px;
        }

        .nav-links a:hover {
            color: #38bdf8;
        }

        .hero {
            min-height: 500px;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 40px;
            background: linear-gradient(135deg, #dbeafe, #f5d0fe);
        }

        .hero-content h1 {
            font-size: 52px;
            color: #1e293b;
            margin-bottom: 20px;
        }

        .hero-content p {
            font-size: 20px;
            color: #475569;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            padding: 14px 28px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 17px;
            margin: 8px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .features {
            padding: 50px;
            text-align: center;
        }

        .features h2 {
            font-size: 32px;
            margin-bottom: 30px;
            color: #1e293b;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .card {
            width: 250px;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .card h3 {
            margin-bottom: 12px;
            color: #2563eb;
        }

        .card p {
            color: #64748b;
            line-height: 1.5;
        }

        footer {
            background: #1e293b;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 30px;
        }

    </style>

</head>

<body>

    <nav class="navbar">

        <div class="logo">
            📚 BookStore
        </div>

        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <a href="admin_login.jsp">Admin</a>
        </div>

    </nav>


    <section class="hero">

        <div class="hero-content">

            <h1>Welcome to Online Book Store 📚</h1>

            <p>
                Discover your favorite books and start reading today.
            </p>

            <a href="login.jsp" class="btn">
                Shop Books
            </a>

            <a href="register.jsp" class="btn">
                Create Account
            </a>

        </div>

    </section>


    <section class="features">

        <h2>Why Choose Our Book Store?</h2>

        <div class="cards">

            <div class="card">
                <h3>📖 Wide Collection</h3>
                <p>
                    Explore books from different categories and authors.
                </p>
            </div>

            <div class="card">
                <h3>🔍 Easy Search</h3>
                <p>
                    Quickly find books using title, author or category.
                </p>
            </div>

            <div class="card">
                <h3>🛒 Easy Shopping</h3>
                <p>
                    Add your favorite books to cart and place orders easily.
                </p>
            </div>

            <div class="card">
                <h3>🚚 Easy Orders</h3>
                <p>
                    Track your orders and view your complete order history.
                </p>
            </div>

        </div>

    </section>


    <footer>

        <p>
            © 2026 Online Book Store | All Rights Reserved
        </p>

    </footer>

</body>

</html>