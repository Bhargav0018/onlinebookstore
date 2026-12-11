<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Order Placed</title>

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

    align-items: center;

    justify-content: center;

    background:
    linear-gradient(135deg,#667eea,#764ba2);
}


.success-card {

    width: 90%;

    max-width: 550px;

    background: white;

    padding: 45px;

    border-radius: 25px;

    text-align: center;

    box-shadow:
    0 20px 50px rgba(0,0,0,0.25);
}


.success-icon {

    width: 100px;

    height: 100px;

    margin: auto;

    border-radius: 50%;

    background: #e8f8ee;

    display: flex;

    align-items: center;

    justify-content: center;

    font-size: 55px;
}


h1 {

    margin-top: 25px;

    color: #28a745;

    font-size: 32px;
}


.message {

    color: #666;

    margin-top: 12px;

    line-height: 1.6;
}


.order-info {

    margin-top: 25px;

    padding: 20px;

    border-radius: 15px;

    background: #f7f8ff;

    text-align: left;
}


.info-row {

    display: flex;

    justify-content: space-between;

    padding: 9px 0;

    border-bottom: 1px solid #ddd;

}


.info-row:last-child {

    border-bottom: none;
}


.label {

    color: #666;
}


.value {

    font-weight: bold;

    color: #333;
}


.amount {

    color: #667eea;

    font-size: 20px;
}


.btn {

    display: inline-block;

    margin-top: 25px;

    padding: 13px 28px;

    background:
    linear-gradient(135deg,#667eea,#764ba2);

    color: white;

    text-decoration: none;

    border-radius: 25px;

    font-weight: bold;

    transition: 0.3s;
}


.btn:hover {

    transform: translateY(-3px);

    box-shadow:
    0 8px 20px rgba(102,126,234,0.3);
}


</style>

</head>


<body>


<%

    Object orderId =
        session.getAttribute(
            "lastOrderId"
        );


    Object amount =
        session.getAttribute(
            "lastOrderAmount"
        );


    Object payment =
        session.getAttribute(
            "lastPaymentMethod"
        );


    Object customer =
        session.getAttribute(
            "customerName"
        );

%>


<div class="success-card">


    <div class="success-icon">

        ✅

    </div>


    <h1>

        Order Placed Successfully!

    </h1>


    <p class="message">

        Thank you
        <strong>
            <%= customer != null ? customer : "Customer" %>
        </strong>!

        <br>

        Your book order has been successfully placed.

    </p>


    <div class="order-info">


        <div class="info-row">

            <span class="label">
                Order ID
            </span>

            <span class="value">
                #<%= orderId %>
            </span>

        </div>


        <div class="info-row">

            <span class="label">
                Payment Method
            </span>

            <span class="value">

                <%
                    if ("UPI".equals(payment)) {
                %>

                    📱 UPI

                <%
                    } else {
                %>

                    💵 Cash on Delivery

                <%
                    }
                %>

            </span>

        </div>


        <div class="info-row">

            <span class="label">
                Order Amount
            </span>

            <span class="value amount">
                ₹<%= amount %>
            </span>

        </div>


        <div class="info-row">

            <span class="label">
                Status
            </span>

            <span class="value"
                  style="color:#28a745;">

                Placed

            </span>

        </div>


    </div>


    <a href="dashboard.jsp"
       class="btn">

        🏠 Back to Dashboard

    </a>


    <a href="BookServlet"
       class="btn"
       style="margin-left:8px;">

        📚 Continue Shopping

    </a>


</div>


</body>

</html>