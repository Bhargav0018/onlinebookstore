<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Search Results</title>

<style>

body {
    margin: 0;
    font-family: Arial, sans-serif;

    min-height: 100vh;

    background: linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );
}

.navbar {
    height: 70px;

    display: flex;
    align-items: center;
    justify-content: space-between;

    padding: 0 50px;

    color: white;

    background: rgba(255,255,255,0.15);
}

.logo {
    font-size: 25px;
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
    width: 90%;
    max-width: 1200px;

    margin: 40px auto;
}

h1 {
    text-align: center;

    color: white;

    margin-bottom: 35px;
}

.book-grid {
    display: grid;

    grid-template-columns:
        repeat(4, 1fr);

    gap: 25px;
}

.card {
    background: white;

    border-radius: 20px;

    padding: 20px;

    text-align: center;

    box-shadow:
        0 10px 30px rgba(0,0,0,0.2);
}

.card h2 {
    color: #333;
}

.author {
    color: #666;
}

.price {
    color: #667eea;

    font-size: 22px;

    font-weight: bold;

    margin: 10px;
}

.category {
    color: #555;

    margin: 10px;
}

@media(max-width:1000px) {

    .book-grid {
        grid-template-columns:
            repeat(2,1fr);
    }

}

@media(max-width:600px) {

    .book-grid {
        grid-template-columns: 1fr;
    }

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

<%

String keyword =
    (String) request.getAttribute("keyword");

List<String[]> books =
    (List<String[]>) request.getAttribute("books");

%>

<h1>
    🔍 Search Results for "<%= keyword %>"
</h1>

<div class="book-grid">

<%

if (books != null && !books.isEmpty()) {

    for (String[] book : books) {

%>

<div class="card">

    <h2>
        📖 <%= book[1] %>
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

</div>

<%

    }

} else {

%>

<h2 style="color:white;">
    No books found.
</h2>

<%

}

%>

</div>

</div>

</body>

</html>