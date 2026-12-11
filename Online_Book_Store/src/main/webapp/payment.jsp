<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Payment - Online Book Store</title>

<style>

*{
    box-sizing:border-box;
    margin:0;
    padding:0;
    font-family:Arial,sans-serif;
}

body{

    min-height:100vh;

    background:
    linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );

    display:flex;
    justify-content:center;
    align-items:center;

}

.payment-card{

    width:450px;

    background:white;

    border-radius:25px;

    padding:35px;

    box-shadow:
    0 20px 50px
    rgba(0,0,0,0.3);

}

.icon{

    text-align:center;

    font-size:55px;

    margin-bottom:10px;
}

h1{

    text-align:center;

    color:#333;

    margin-bottom:10px;
}

.subtitle{

    text-align:center;

    color:#777;

    margin-bottom:25px;
}

.amount{

    background:
    linear-gradient(
        135deg,
        #667eea,
        #764ba2
    );

    color:white;

    padding:20px;

    border-radius:15px;

    text-align:center;

    margin-bottom:25px;
}

.amount small{

    display:block;

    margin-bottom:5px;
}

.amount strong{

    font-size:32px;
}

.payment-info{

    background:#f5f6ff;

    padding:15px;

    border-radius:12px;

    margin-bottom:20px;

    color:#444;

}

.pay-now{

    width:100%;

    padding:15px;

    border:none;

    border-radius:30px;

    background:#667eea;

    color:white;

    font-size:18px;

    font-weight:bold;

    cursor:pointer;

}

.pay-now:hover{

    background:#4c5fd5;

}

.secure{

    text-align:center;

    color:#777;

    font-size:13px;

    margin-top:15px;

}

</style>

</head>

<body>


<div class="payment-card">

    <div class="icon">
        💳
    </div>

    <h1>
        Secure Payment
    </h1>

    <div class="subtitle">
        Complete your payment to place the order
    </div>


    <div class="amount">

        <small>
            Amount Payable
        </small>

        <strong>
            ₹<%= session.getAttribute("order_total") %>
        </strong>

    </div>


    <div class="payment-info">

        <strong>
            Payment Method:
        </strong>

        <%= session.getAttribute("payment_method") %>

    </div>


    <div class="payment-info">

        <strong>
            Delivery Address:
        </strong>

        <br><br>

        <%= session.getAttribute("customer_address") %>

    </div>


    <form action="PaymentSuccessServlet"
          method="post">

        <button type="submit"
                class="pay-now">

            🔒 Pay Now

        </button>

    </form>


    <div class="secure">

        🔐 Demo Secure Payment • Your payment details are not stored

    </div>

</div>

</body>

</html>