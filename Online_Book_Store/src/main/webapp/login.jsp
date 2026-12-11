<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Book Store - Login</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .login-container {
            width: 400px;
            padding: 40px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.25);
        }

        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-bottom: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-size: 15px;
            outline: none;
        }

        input:focus {
            border-color: #667eea;
        }

        button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            opacity: 0.9;
        }

        .register-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }

        .register-link a {
            color: #667eea;
            font-weight: bold;
            text-decoration: none;
        }
        /* ================= LOGIN ERROR ================= */

.error-message {
    width: 100%;

    margin: 12px 0 15px 0;

    padding: 11px 15px;

    background: #ffe5e5;

    border: 1px solid #ff4d4d;

    border-left: 5px solid #e53935;

    border-radius: 10px;

    color: #d32f2f;

    font-size: 14px;

    font-weight: 600;

    text-align: center;

    box-shadow: 0 3px 10px rgba(255, 0, 0, 0.10);

    animation: errorShake 0.3s ease-in-out;
}


/* Small shake animation */

@keyframes errorShake {

    0% {
        transform: translateX(0);
    }

    25% {
        transform: translateX(-4px);
    }

    50% {
        transform: translateX(4px);
    }

    75% {
        transform: translateX(-3px);
    }

    100% {
        transform: translateX(0);
    }

}
    </style>
</head>

<body>

<div class="login-container">

    <h1>Welcome Back</h1>

    <p class="subtitle">
        Login to Online Book Store
    </p>

    <form action="LoginServlet" method="post">

        <label>Email</label>
        <input type="email"
               name="email"
               placeholder="Enter your email"
               required>

        <label>Password</label>
        <input type="password"
               name="password"
               placeholder="Enter your password"
               required>
               <%
    String error = (String) request.getAttribute("error");
%>

<% if (error != null) { %>

    <div class="error-message">
         <%= error %>
    </div>

<% } %>

        <button type="submit">
            Login
        </button>

    </form>

    <div class="register-link">
        Don't have an account?
        <a href="register.jsp">Create Account</a>
    </div>

</div>

</body>
</html>