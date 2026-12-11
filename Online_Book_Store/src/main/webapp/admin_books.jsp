<%@ page language="java" contentType="text/html; charset=UTF-8"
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

<title>Manage Books - Admin</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;
    background: linear-gradient(135deg, #141e30, #243b55);
}

.navbar {
    height: 70px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);

    display: flex;
    align-items: center;
    justify-content: space-between;

    padding: 0 45px;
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

.container {
    width: 90%;
    max-width: 1000px;
    margin: 40px auto;
}

.heading {
    color: white;
    text-align: center;
    margin-bottom: 30px;
}

.heading h1 {
    font-size: 38px;
    margin-bottom: 8px;
}

.form-box {
    background: white;
    padding: 30px;

    border-radius: 20px;

    box-shadow:
        0 10px 30px
        rgba(0,0,0,0.25);
}

.form-box h2 {
    color: #243b55;
    margin-bottom: 25px;
    text-align: center;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

.field {
    display: flex;
    flex-direction: column;
}

.field.full {
    grid-column: 1 / 3;
}

label {
    font-weight: bold;
    color: #444;
    margin-bottom: 7px;
}

input,
textarea,
select {
    width: 100%;
    padding: 12px;

    border: 1px solid #ddd;
    border-radius: 10px;

    outline: none;
    font-size: 15px;
}

textarea {
    height: 100px;
    resize: none;
}

input:focus,
textarea:focus,
select:focus {
    border-color: #667eea;
}

.add-btn {
    grid-column: 1 / 3;

    border: none;

    padding: 14px;

    border-radius: 25px;

    background: linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );

    color: white;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;
}

.add-btn:hover {
    opacity: 0.9;
}

@media(max-width: 700px) {

    .form-grid {
        grid-template-columns: 1fr;
    }

    .field.full,
    .add-btn {
        grid-column: 1;
    }

    .navbar {
        padding: 0 20px;
    }
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        🔐 Admin Panel
    </div>

    <a href="admin_dashboard.jsp"
       class="nav-btn">
        🏠 Dashboard
    </a>

</div>


<div class="container">

    <div class="heading">

        <h1>📚 Manage Books</h1>

        <p>Add new books to the Online Book Store</p>

    </div>
    <%
    String success = request.getParameter("success");

    if ("BookAdded".equals(success)) {
%>

    <div style="
        background:#d4edda;
        color:#155724;
        padding:12px;
        border-radius:10px;
        text-align:center;
        margin-bottom:20px;
        font-weight:bold;
    ">
        ✅ Book added successfully!
    </div>

<%
    }
%>


    <div class="form-box">

        <h2>➕ Add New Book</h2>

        <form action="AddBookServlet" method="post">

            <div class="form-grid">


                <div class="field">

                    <label>Book Title</label>

                    <input
                        type="text"
                        name="title"
                        placeholder="Enter book title"
                        required>

                </div>


                <div class="field">

                    <label>Author</label>

                    <input
                        type="text"
                        name="author"
                        placeholder="Enter author name"
                        required>

                </div>


                <div class="field">

                    <label>Price</label>

                    <input
                        type="number"
                        name="price"
                        step="0.01"
                        min="0"
                        placeholder="Enter price"
                        required>

                </div>


                <div class="field">

                    <label>Category</label>

                    <select name="category" required>

                        <option value="">
                            Select Category
                        </option>

                        <option value="Fiction">
                            Fiction
                        </option>

                        <option value="Science">
                            Science
                        </option>

                        <option value="Technology">
                            Technology
                        </option>

                        <option value="Education">
                            Education
                        </option>

                        <option value="History">
                            History
                        </option>

                        <option value="Self Help">
                            Self Help
                        </option>

                        <option value="Biography">
                            Biography
                        </option>

                        <option value="Comics">
                            Comics
                        </option>

                    </select>

                </div>


                <div class="field">

                    <label>Stock</label>

                    <input
                        type="number"
                        name="stock"
                        min="0"
                        placeholder="Enter stock"
                        required>

                </div>


                <div class="field">

                    <label>Image URL</label>

                    <input
                        type="text"
                        name="image"
                        placeholder="Enter image URL">

                </div>


                <div class="field full">

                    <label>Description</label>

                    <textarea
                        name="description"
                        placeholder="Enter book description"
                        required></textarea>

                </div>


                <button
                    type="submit"
                    class="add-btn">

                    ➕ Add Book

                </button>

            </div>

        </form>

    </div>

</div>

</body>

</html>