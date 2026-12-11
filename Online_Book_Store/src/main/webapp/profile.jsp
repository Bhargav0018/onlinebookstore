<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.bookstore.util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Profile - Online Book Store</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(135deg,#667eea,#764ba2);
}

.navbar{
    height:70px;
    display:flex;
    align-items:center;
    justify-content:space-between;
    padding:0 50px;
    color:white;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(12px);
}

.logo{
    font-size:26px;
    font-weight:bold;
}

.nav-btn{
    text-decoration:none;
    color:white;
    padding:10px 20px;
    margin-left:10px;
    border-radius:25px;
    background:rgba(255,255,255,0.2);
}

.nav-btn:hover{
    background:rgba(255,255,255,0.35);
}

.container{
    width:90%;
    max-width:650px;
    margin:50px auto;
}

.profile-card{
    background:white;
    border-radius:25px;
    padding:40px;
    box-shadow:0 15px 40px rgba(0,0,0,0.25);
}

.profile-icon{
    width:100px;
    height:100px;
    margin:0 auto 20px;
    border-radius:50%;
    background:linear-gradient(135deg,#667eea,#764ba2);
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:50px;
}

h1{
    text-align:center;
    color:#333;
    margin-bottom:30px;
}

.info{
    background:#f5f6ff;
    padding:18px;
    border-radius:15px;
    margin-bottom:15px;
}

.label{
    color:#777;
    font-size:13px;
    margin-bottom:5px;
}

.value{
    color:#333;
    font-size:18px;
    font-weight:bold;
}

.back-btn{
    display:block;
    text-align:center;
    margin-top:25px;
    padding:13px;
    background:#667eea;
    color:white;
    text-decoration:none;
    border-radius:25px;
}

.back-btn:hover{
    background:#4c5fd5;
}

.error{
    text-align:center;
    color:#dc3545;
    font-weight:bold;
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        📚 Online Book Store
    </div>

    <div>

        <a href="dashboard.jsp" class="nav-btn">
            Dashboard
        </a>

        <a href="cart.jsp" class="nav-btn">
            🛒 My Cart
        </a>

    </div>

</div>


<div class="container">

<div class="profile-card">

    <div class="profile-icon">
        👤
    </div>

    <h1>My Profile</h1>

<%

Object userObject = session.getAttribute("userId");

if(userObject == null){

%>

    <div class="error">
        Please login to view your profile.
    </div>

<%

}else{

    int userId =
        Integer.parseInt(userObject.toString());

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try{

        con = DBConnection.getConnection();

        String sql =
            "SELECT user_id, name, email " +
            "FROM users " +
            "WHERE user_id = ?";

        ps = con.prepareStatement(sql);

        ps.setInt(1,userId);

        rs = ps.executeQuery();

        if(rs.next()){

%>

    <div class="info">

        <div class="label">
            User ID
        </div>

        <div class="value">
            <%= rs.getInt("user_id") %>
        </div>

    </div>


    <div class="info">

        <div class="label">
            Name
        </div>

        <div class="value">
            👤 <%= rs.getString("name") %>
        </div>

    </div>


    <div class="info">

        <div class="label">
            Email
        </div>

        <div class="value">
            📧 <%= rs.getString("email") %>
        </div>

    </div>


<%

        }else{

%>

    <div class="error">
        User details not found.
    </div>

<%

        }

    }catch(Exception e){

%>

    <div class="error">
        Unable to load profile.
    </div>

<%

        e.printStackTrace();

    }finally{

        try{
            if(rs != null) rs.close();
        }catch(Exception e){}

        try{
            if(ps != null) ps.close();
        }catch(Exception e){}

        try{
            if(con != null) con.close();
        }catch(Exception e){}

    }

}

%>

    <a href="dashboard.jsp" class="back-btn">
        ← Back to Dashboard
    </a>

</div>

</div>

</body>

</html>