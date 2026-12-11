<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.bookstore.util.DBConnection" %>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Checkout - Online Book Store</title>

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
    linear-gradient(135deg,#667eea,#764ba2);

    padding-bottom: 50px;
}


/* NAVBAR */

.navbar {

    height: 70px;

    display: flex;

    align-items: center;

    justify-content: space-between;

    padding: 0 50px;

    color: white;

    background: rgba(255,255,255,0.15);

    backdrop-filter: blur(12px);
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

    background: rgba(255,255,255,0.20);

}


/* CONTAINER */

.container {

    width: 92%;

    max-width: 900px;

    margin: 40px auto;
}

h1 {

    text-align: center;

    color: white;

    margin-bottom: 30px;

    font-size: 38px;
}


/* CARD */

.checkout-card {

    background: white;

    border-radius: 22px;

    padding: 35px;

    box-shadow:
    0 15px 40px rgba(0,0,0,0.25);
}


/* SECTION */

.section {

    margin-bottom: 30px;
}

.section h2 {

    color: #333;

    margin-bottom: 20px;
}


/* INPUT */

.input-group {

    margin-bottom: 15px;
}

.input-group label {

    display: block;

    margin-bottom: 7px;

    font-weight: bold;

    color: #444;
}

.input-group input,
.input-group textarea {

    width: 100%;

    padding: 13px;

    border: 1px solid #ddd;

    border-radius: 10px;

    outline: none;

    font-size: 15px;
}

.input-group textarea {

    height: 90px;

    resize: none;
}

.input-group input:focus,
.input-group textarea:focus {

    border-color: #667eea;

    box-shadow:
    0 0 0 3px rgba(102,126,234,0.12);
}


/* PAYMENT OPTIONS */

.payment-options {

    display: grid;

    grid-template-columns: 1fr 1fr;

    gap: 20px;
}

.payment-option {

    border: 2px solid #ddd;

    border-radius: 15px;

    padding: 20px;

    cursor: pointer;

    transition: 0.3s;
}

.payment-option:hover {

    border-color: #667eea;

    transform: translateY(-3px);
}

.payment-option input {

    margin-right: 10px;
}

.payment-title {

    font-size: 18px;

    font-weight: bold;

    color: #333;
}

.payment-description {

    color: #777;

    font-size: 13px;

    margin-top: 8px;
}


/* PAYMENT DETAILS */

.payment-details {

    display: none;

    margin-top: 20px;

    padding: 20px;

    border-radius: 15px;

    background: #f7f8ff;

    border: 1px solid #e3e5ff;
}


/* UPI */

.upi-box {

    text-align: center;
}

.upi-box h3 {

    color: #667eea;

    margin-bottom: 15px;
}

.upi-input {

    width: 100%;

    padding: 13px;

    border: 1px solid #ddd;

    border-radius: 10px;

    font-size: 15px;
}


/* COD */

.cod-box {

    text-align: center;

    padding: 10px;
}

.cod-icon {

    font-size: 55px;

    margin-bottom: 10px;
}

.cod-box h3 {

    color: #28a745;

    margin-bottom: 8px;
}

.cod-box p {

    color: #666;
}


/* TOTAL */

.total-box {

    margin-top: 25px;

    padding: 20px;

    background: #f7f8ff;

    border-radius: 15px;

    display: flex;

    justify-content: space-between;

    font-size: 22px;

    font-weight: bold;
}

.total-amount {

    color: #667eea;
}


/* BUTTON */

.place-order-btn {

    width: 100%;

    margin-top: 25px;

    padding: 15px;

    border: none;

    border-radius: 30px;

    background:
    linear-gradient(135deg,#667eea,#764ba2);

    color: white;

    font-size: 18px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;
}

.place-order-btn:hover {

    transform: translateY(-3px);

    box-shadow:
    0 8px 20px rgba(102,126,234,0.35);
}


/* RESPONSIVE */

@media(max-width:650px) {

    .navbar {

        padding: 15px 20px;

        height: auto;
    }

    .payment-options {

        grid-template-columns: 1fr;
    }

    .checkout-card {

        padding: 20px;
    }

}

</style>

</head>


<body>


<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">

        📚 Online Book Store

    </div>

    <a href="cart.jsp"
       class="nav-btn">

        🛒 Back to Cart

    </a>

</div>



<div class="container">

    <h1>
        🛍️ Checkout
    </h1>


    <div class="checkout-card">


        <form action="PlaceOrderServlet"
              method="post"
              onsubmit="return validatePayment();">


            <!-- ================= DELIVERY ================= -->

            <div class="section">

                <h2>
                    📍 Delivery Details
                </h2>


                <div class="input-group">

                    <label>
                        Full Name
                    </label>

                    <input type="text"
                           name="name"
                           required
                           placeholder="Enter your full name">

                </div>


                <div class="input-group">

                    <label>
                        Phone Number
                    </label>

                    <input type="tel"
                           name="phone"
                           required
                           placeholder="Enter phone number">

                </div>


                <div class="input-group">

                    <label>
                        Delivery Address
                    </label>

                    <textarea
                        name="address"
                        required
                        placeholder="Enter complete delivery address"></textarea>

                </div>

            </div>



            <!-- ================= PAYMENT ================= -->

            <div class="section">

                <h2>
                    💳 Select Payment Method
                </h2>


                <div class="payment-options">


                    <!-- UPI -->

                    <label class="payment-option">

                        <input type="radio"
                               name="paymentMethod"
                               value="UPI"
                               onclick="showUPI()"
                               required>

                        <span class="payment-title">
                            📱 UPI Payment
                        </span>

                        <div class="payment-description">

                            Pay securely using UPI

                        </div>

                    </label>



                    <!-- COD -->

                    <label class="payment-option">

                        <input type="radio"
                               name="paymentMethod"
                               value="COD"
                               onclick="showCOD()">

                        <span class="payment-title">
                            💵 Cash on Delivery
                        </span>

                        <div class="payment-description">

                            Pay when your order arrives

                        </div>

                    </label>


                </div>



                <!-- ================= UPI DETAILS ================= -->

                <div id="upiDetails"
                     class="payment-details">

                    <div class="upi-box">

                        <h3>
                            📱 UPI Payment
                        </h3>

                        <p style="color:#666;margin-bottom:15px;">

                            Enter your UPI ID to continue

                        </p>


                        <input
                            type="text"
                            id="upiId"
                            name="upiId"
                            class="upi-input"
                            placeholder="example@upi">


                        <p style="
                            margin-top:10px;
                            font-size:13px;
                            color:#777;">

                            Example:
                            yourname@upi

                        </p>

                    </div>

                </div>



                <!-- ================= COD DETAILS ================= -->

                <div id="codDetails"
                     class="payment-details">

                    <div class="cod-box">

                        <div class="cod-icon">
                            💵
                        </div>

                        <h3>
                            Cash on Delivery
                        </h3>

                        <p>

                            You can pay cash when your
                            order is delivered.

                        </p>

                    </div>

                </div>

            </div>



<%

    /* ================= GET TOTAL ================= */

    Object userObject =
        session.getAttribute("userId");

    double grandTotal = 0;

    if (userObject != null) {

        int userId =
            Integer.parseInt(
                userObject.toString()
            );

        Connection con = null;

        PreparedStatement ps = null;

        ResultSet rs = null;


        try {

            con =
                DBConnection.getConnection();


            String sql =
                "SELECT SUM(b.price * c.quantity) " +
                "FROM cart c " +
                "JOIN books b " +
                "ON c.book_id = b.book_id " +
                "WHERE c.user_id = ?";


            ps =
                con.prepareStatement(sql);

            ps.setInt(1,userId);

            rs =
                ps.executeQuery();


            if (rs.next()) {

                grandTotal =
                    rs.getDouble(1);

            }


        } catch(Exception e) {

            out.println(
                "<p style='color:red;'>"
                + e.getMessage()
                + "</p>"
            );

        } finally {

            try {
                if(rs != null) rs.close();
            } catch(Exception e) {}

            try {
                if(ps != null) ps.close();
            } catch(Exception e) {}

            try {
                if(con != null) con.close();
            } catch(Exception e) {}

        }

    }

%>



            <!-- ================= TOTAL ================= -->

            <div class="total-box">

                <span>
                    Order Total
                </span>

                <span class="total-amount">

                    ₹<%= String.format(
                        "%.2f",
                        grandTotal
                    ) %>

                </span>

            </div>



            <!-- ================= PLACE ORDER ================= -->

            <button type="submit"
                    class="place-order-btn">

                ✅ Place Order

            </button>


        </form>


    </div>

</div>



<script>


/* ================= UPI ================= */

function showUPI() {

    document.getElementById(
        "upiDetails"
    ).style.display = "block";


    document.getElementById(
        "codDetails"
    ).style.display = "none";


    document.getElementById(
        "upiId"
    ).required = true;

}


/* ================= COD ================= */

function showCOD() {

    document.getElementById(
        "upiDetails"
    ).style.display = "none";


    document.getElementById(
        "codDetails"
    ).style.display = "block";


    document.getElementById(
        "upiId"
    ).required = false;

}


/* ================= VALIDATION ================= */

function validatePayment() {

    const upi =
        document.querySelector(
            'input[name="paymentMethod"]:checked'
        );


    if (!upi) {

        alert(
            "Please select a payment method."
        );

        return false;
    }


    if (upi.value === "UPI") {

        const upiId =
            document.getElementById(
                "upiId"
            ).value.trim();


        if (upiId === "") {

            alert(
                "Please enter your UPI ID."
            );

            return false;
        }

    }


    return true;

}

</script>


</body>

</html>