<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Options</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f6f7fb; margin: 0; padding: 0; }
        .container { width: 480px; margin: 40px auto; background: #fff; border-radius: 10px;
                     box-shadow: 0 4px 12px rgba(0,0,0,0.1); padding: 25px; }
        h2 { text-align: center; color: #333; }
        .amount { font-size: 18px; margin-bottom: 15px; font-weight: bold; color: green; text-align: center; }
        .section { margin: 20px 0; }
        .section h3 { font-size: 16px; margin-bottom: 10px; color: #444; border-bottom: 1px solid #eee; padding-bottom: 5px; }
        .option { display: flex; align-items: center; padding: 12px; border: 1px solid #ddd; border-radius: 8px;
                  margin-bottom: 10px; background: #fafafa; cursor: pointer; }
        .option:hover { background: #f1f1f1; }
        .option img { width: 32px; height: 32px; margin-right: 12px; }
        .option span { flex: 1; font-size: 15px; color: #333; }
        .btn { display: block; width: 100%; padding: 14px; background: #007bff; border: none;
               border-radius: 8px; color: #fff; font-size: 16px; cursor: pointer; margin-top: 15px; }
        .btn:hover { background: #0056b3; }
        input[type="radio"] { margin-right: 10px; }
        input[type="text"], input[type="email"], input[type="number"] {
            width: 100%; padding: 10px; margin: 8px 0; border: 1px solid #ccc;
            border-radius: 6px; font-size: 14px;
        }
        .terms { font-size: 13px; color: #555; margin-top: 10px; }

        /* Popup styles */
        .popup {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            z-index: 1000;
            width: 90%;
            max-width: 300px;
            text-align: center;
        }

        .popup img {
            width: 80%;
            max-width: 250px;
            margin: 15px 0;
        }

        .popup button {
            display: inline-block;
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            background: #28a745;
            color: #fff;
            cursor: pointer;
        }

        .overlay {
            display: none;
            position: fixed;
            top:0; left:0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.4);
            z-index: 900;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Payment Options</h2>

    <%
        String amount = request.getParameter("amount");
        if (amount == null || amount.trim().isEmpty()) {
            amount = "18000";  // default fallback
        }
    %>

    <div class="amount">
        To Pay: ₹<%= amount %>
    </div>

    <form id="paymentForm" action="PaymentServlet" method="post">
        <input type="hidden" name="amount" value="<%= amount %>">

        <!-- Customer Details -->
        <div class="section">
            <h3>Customer Details</h3>
            <input type="text" name="name" placeholder="Enter your name" required>
            <input type="email" name="email" placeholder="Enter your email" required>
        </div>

        <!-- UPI Payments -->
        <div class="section">
            <h3>UPI Payments</h3>
            <label class="option">
                <input type="radio" name="paymentMode" value="Google Pay UPI"> 
                <img src="images/googlepay.jpg" alt="Google Pay"><span>Google Pay (UPI)</span>
            </label>
            <label class="option">
                <input type="radio" name="paymentMode" value="PhonePe UPI"> 
                <img src="images/phonepe.jpg" alt="PhonePe"><span>PhonePe UPI</span>
            </label>
            <label class="option">
                <input type="radio" name="paymentMode" value="Paytm UPI"> 
                <img src="images/paytm.jpg" alt="Paytm"><span>Paytm UPI</span>
            </label>
        </div>

        <!-- Other payment methods omitted for brevity -->
        <!-- Card, Wallet, Netbanking sections... -->

        <div class="terms">
            <input type="checkbox" name="terms" required> I agree to the <a href="#">Terms & Conditions</a>.
        </div>

        <button type="submit" class="btn">Proceed to Pay</button>
    </form>
</div>

<!-- Popups -->
<div id="phonepe-popup" class="popup">
    <h3>Scan PhonePe QR</h3>
    <img src="images/PhonePay.jpeg" alt="PhonePe Scanner">
    <button onclick="completePayment()">Payment Done</button>
</div>

<div id="paytm-popup" class="popup">
    <h3>Scan Paytm QR</h3>
    <img src="images/Paytm1.jpg" alt="Paytm Scanner">
    <button onclick="completePayment()">Payment Done</button>
</div>

<div id="overlay" class="overlay"></div>

<script>
// Intercept form submit
document.getElementById('paymentForm').addEventListener('submit', function(e) {
    const selected = document.querySelector('input[name="paymentMode"]:checked');
    if(selected && (selected.value.includes('UPI'))) {
        e.preventDefault(); // prevent immediate submit
        showPopup(selected.value);
    }
});

// Show popup based on selected UPI
function showPopup(mode) {
    document.getElementById('overlay').style.display = 'block';
    if(mode.includes('PhonePe')) {
        document.getElementById('phonepe-popup').style.display = 'block';
    } else if(mode.includes('Paytm')) {
        document.getElementById('paytm-popup').style.display = 'block';
    } else if(mode.includes('Google Pay')) {
        alert("Google Pay UPI flow can be handled here."); // simple demo
    }
}

// Complete payment (close popup and submit form)
function completePayment() {
    hideAllPopups();
    document.getElementById('paymentForm').submit();
}

function hideAllPopups() {
    document.getElementById('phonepe-popup').style.display = 'none';
    document.getElementById('paytm-popup').style.display = 'none';
    document.getElementById('overlay').style.display = 'none';
}
</script>
</body>
</html>
