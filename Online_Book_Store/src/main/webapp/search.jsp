<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Search Books</title>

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
    backdrop-filter: blur(12px);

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

.nav-btn {
    text-decoration: none;
    color: white;

    padding: 10px 20px;

    border-radius: 25px;

    background: rgba(255,255,255,0.2);
}

.container {
    width: 90%;
    max-width: 900px;

    margin: 80px auto;

    text-align: center;
}

h1 {
    color: white;
    font-size: 40px;
    margin-bottom: 30px;
}

.search-box {
    background: white;

    padding: 30px;

    border-radius: 20px;

    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

input {
    width: 70%;

    padding: 15px;

    border: 2px solid #667eea;

    border-radius: 30px;

    font-size: 16px;

    outline: none;
}

button {
    padding: 15px 25px;

    border: none;

    border-radius: 30px;

    background: #667eea;

    color: white;

    font-size: 16px;

    cursor: pointer;

    margin-left: 10px;
}

button:hover {
    background: #4c5fd5;
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        📚 Online Book Store
    </div>

    <a href="dashboard.jsp" class="nav-btn">
        Dashboard
    </a>

</div>

<div class="container">

    <h1>🔍 Search Books</h1>

    <div class="search-box">

        <form action="SearchServlet" method="get">

            <input
                type="text"
                name="keyword"
                placeholder="Enter book title or author..."
                required>

            <button type="submit">
                Search
            </button>

        </form>

    </div>

</div>

</body>
</html>