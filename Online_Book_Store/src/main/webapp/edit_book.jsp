<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("adminUsername") == null) {

        response.sendRedirect("admin_login.jsp");

        return;
    }

    Integer bookId =
        (Integer) request.getAttribute("bookId");

    String title =
        (String) request.getAttribute("title");

    String author =
        (String) request.getAttribute("author");

    Double price =
        (Double) request.getAttribute("price");

    String category =
        (String) request.getAttribute("category");

    Integer stock =
        (Integer) request.getAttribute("stock");

    String description =
        (String) request.getAttribute("description");

    String image =
        (String) request.getAttribute("image");
%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Edit Book - Admin</title>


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

    padding-bottom: 50px;
}


/* ================= NAVBAR ================= */

.navbar {

    height: 70px;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 45px;

    color: white;

    background:
        rgba(255,255,255,0.10);

    backdrop-filter: blur(12px);
}


.logo {

    font-size: 25px;

    font-weight: bold;
}


.nav-btn {

    text-decoration: none;

    color: white;

    background:
        rgba(255,255,255,0.20);

    padding: 10px 20px;

    border-radius: 25px;

    transition: 0.3s;
}


.nav-btn:hover {

    background:
        rgba(255,255,255,0.35);

}


/* ================= CONTAINER ================= */

.container {

    width: 90%;

    max-width: 800px;

    margin: 45px auto;
}


/* ================= HEADING ================= */

.heading {

    text-align: center;

    color: white;

    margin-bottom: 30px;
}


.heading h1 {

    font-size: 40px;

    margin-bottom: 10px;
}


.heading p {

    font-size: 17px;
}


/* ================= FORM CARD ================= */

.form-card {

    background: white;

    padding: 35px;

    border-radius: 25px;

    box-shadow:
        0 15px 40px
        rgba(0,0,0,0.30);
}


/* ================= FORM GROUP ================= */

.form-group {

    margin-bottom: 20px;
}


label {

    display: block;

    margin-bottom: 8px;

    color: #333;

    font-weight: bold;

    font-size: 15px;
}


input,
select,
textarea {

    width: 100%;

    padding: 13px 15px;

    border: 1px solid #ddd;

    border-radius: 12px;

    font-size: 15px;

    outline: none;

    transition: 0.3s;

    background: #fafafa;
}


input:focus,
select:focus,
textarea:focus {

    border-color: #667eea;

    box-shadow:
        0 0 0 3px
        rgba(102,126,234,0.15);

    background: white;
}


textarea {

    min-height: 120px;

    resize: vertical;
}


/* ================= BUTTONS ================= */

.button-group {

    display: flex;

    gap: 15px;

    margin-top: 25px;
}


.update-btn {

    flex: 1;

    border: none;

    padding: 14px;

    border-radius: 25px;

    background: #667eea;

    color: white;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;
}


.update-btn:hover {

    background: #5369dc;

    transform: translateY(-2px);
}


.cancel-btn {

    flex: 1;

    display: flex;

    align-items: center;

    justify-content: center;

    text-decoration: none;

    padding: 14px;

    border-radius: 25px;

    background: #ff4757;

    color: white;

    font-size: 16px;

    font-weight: bold;

    transition: 0.3s;
}


.cancel-btn:hover {

    background: #e6394b;

    transform: translateY(-2px);
}


/* ================= BOOK ID ================= */

.book-id {

    background: #f0f2ff;

    color: #667eea;

    padding: 12px;

    border-radius: 12px;

    margin-bottom: 20px;

    text-align: center;

    font-weight: bold;
}


/* ================= RESPONSIVE ================= */

@media(max-width:600px) {

    .navbar {

        padding: 0 20px;
    }

    .logo {

        font-size: 20px;
    }

    .container {

        width: 94%;
    }

    .form-card {

        padding: 25px 20px;
    }

    .button-group {

        flex-direction: column;
    }

}

</style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<div class="navbar">

    <div class="logo">

        🔐 Admin Panel

    </div>


    <a href="AdminBooksServlet"
       class="nav-btn">

        📚 All Books

    </a>

</div>



<!-- ================= MAIN ================= -->

<div class="container">


    <div class="heading">

        <h1>✏️ Edit Book</h1>

        <p>Update the book details below</p>

    </div>



    <div class="form-card">


        <div class="book-id">

            📖 Book ID:
            <%= bookId %>

        </div>



        <form action="EditBookServlet"
              method="post">


            <!-- BOOK ID -->

            <input
                type="hidden"
                name="bookId"
                value="<%= bookId %>">



            <!-- TITLE -->

            <div class="form-group">

                <label>
                    📚 Book Title
                </label>

                <input
                    type="text"
                    name="title"
                    value="<%= title != null ? title : "" %>"
                    required>

            </div>



            <!-- AUTHOR -->

            <div class="form-group">

                <label>
                    ✍️ Author
                </label>

                <input
                    type="text"
                    name="author"
                    value="<%= author != null ? author : "" %>"
                    required>

            </div>



            <!-- PRICE -->

            <div class="form-group">

                <label>
                    💰 Price
                </label>

                <input
                    type="number"
                    name="price"
                    step="0.01"
                    min="0"
                    value="<%= price != null ? price : 0 %>"
                    required>

            </div>



            <!-- CATEGORY -->

            <div class="form-group">

                <label>
                    📂 Category
                </label>

                <input
                    type="text"
                    name="category"
                    value="<%= category != null ? category : "" %>"
                    required>

            </div>



            <!-- STOCK -->

            <div class="form-group">

                <label>
                    📦 Stock
                </label>

                <input
                    type="number"
                    name="stock"
                    min="0"
                    value="<%= stock != null ? stock : 0 %>"
                    required>

            </div>



            <!-- DESCRIPTION -->

            <div class="form-group">

                <label>
                    📝 Description
                </label>

                <textarea
                    name="description"
                    placeholder="Enter book description..."><%= description != null ? description : "" %></textarea>

            </div>



            <!-- IMAGE -->

            <div class="form-group">

                <label>
                    🖼️ Book Image URL
                </label>

                <input
                    type="text"
                    name="image"
                    value="<%= image != null ? image : "" %>"
                    placeholder="Enter image URL">

            </div>



            <!-- BUTTONS -->

            <div class="button-group">


                <button
                    type="submit"
                    class="update-btn">

                    💾 Update Book

                </button>


                <a
                    href="AdminBooksServlet"
                    class="cancel-btn">

                    ❌ Cancel

                </a>


            </div>


        </form>


    </div>


</div>


</body>

</html>