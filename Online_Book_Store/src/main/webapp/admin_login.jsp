<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Admin Login - Online Book Store</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;

    display: flex;
    justify-content: center;
    align-items: center;

    background: linear-gradient(
        135deg,
        #141e30,
        #243b55
    );
}

.login-box {

    width: 400px;

    background: white;

    padding: 40px;

    border-radius: 25px;

    box-shadow:
        0 15px 40px
        rgba(0,0,0,0.3);

}

.icon {
    text-align: center;
    font-size: 60px;
    margin-bottom: 10px;
}

h1 {
    text-align: center;
    color: #243b55;
    margin-bottom: 30px;
}

label {
    display: block;

    margin-bottom: 7px;

    font-weight: bold;

    color: #444;
}

input {
    width: 100%;

    padding: 13px;

    margin-bottom: 20px;

    border: 1px solid #ddd;

    border-radius: 10px;

    outline: none;

    font-size: 15px;
}

input:focus {
    border-color: #243b55;
}

button {

    width: 100%;

    padding: 13px;

    border: none;

    border-radius: 25px;

    background: #243b55;

    color: white;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;
}

button:hover {
    background: #141e30;
}

.back {
    display: block;

    text-align: center;

    margin-top: 20px;

    color: #667eea;

    text-decoration: none;
}

</style>

</head>

<body>

<div class="login-box">

    <div class="icon">
        🔐
    </div>

    <h1>Admin Login</h1>

    <form action="AdminLoginServlet" method="post">

        <label>Username</label>

        <input
            type="text"
            name="username"
            placeholder="Enter admin username"
            required>

        <label>Password</label>

        <input
            type="password"
            name="password"
            placeholder="Enter admin password"
            required>

        <button type="submit">
            Login as Admin
        </button>

    </form>

    <a href="login.jsp" class="back">
        ← Back to User Login
    </a>

</div>

</body>

</html>