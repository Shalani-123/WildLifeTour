<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Options</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f6f7fb;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 450px;
            margin: 40px auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        .amount {
            font-size: 18px;
            margin-bottom: 15px;
            font-weight: bold;
            color: green;
            text-align: center;
        }
        .section {
            margin: 20px 0;
        }
        .section h3 {
            font-size: 16px;
            margin-bottom: 10px;
            color: #444;
            border-bottom: 1px solid #eee;
            padding-bottom: 5px;
        }
        .option {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-bottom: 10px;
            background: #fafafa;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .option:hover {
            background: #f1f1f1;
        }
        .option img {
            width: 32px;
            height: 32px;
            margin-right: 12px;
        }
        .option span {
            flex: 1;
            font-size: 15px;
            color: #333;
        }
        .btn {
            display: block;
            width: 100%;
            padding: 14px;
            background: #007bff;
            border: none;
            border-radius: 8px;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            margin-top: 15px;
        }
        .btn:hover {
            background: #0056b3;
        }
        .disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Payment Options</h2>
        
        <!-- Dynamic amount from BookNow.jsp -->
        <div class="amount">
            To Pay: ₹<%= request.getParameter("amount") != null ? request.getParameter("amount") : "0" %>
        </div>

        <!-- Pay Later -->
        <div class="section">
            <h3>Pay Later</h3>
            <div class="option disabled">
                <img src="images/simplepay.png" alt="Simpl">
                <span>Simpl (Currently Ineligible)</span>
            </div>
            <div class="option disabled">
                <img src="images/LazyPay.jpg" alt="LazyPay">
                <span>LazyPay (Currently Ineligible)</span>
            </div>
            <div class="option">
                <img src="images/AmazonPayLater.jpg" alt="Amazon Pay Later">
                <span>Amazon Pay Later</span>
                <a href="#">Link</a>
            </div>
        </div>

        <!-- Wallets -->
        <div class="section">
            <h3>Wallets</h3>
            <div class="option">
                <img src="images/phonepe.jpg" alt="PhonePe">
                <span>PhonePe Wallet</span>
            </div>
            <div class="option">
                <img src="images/amazon.jpg" alt="Amazon Pay">
                <span>Amazon Pay Balance</span>
                <a href="#">Link</a>
            </div>
        </div>

        <!-- UPI -->
        <div class="section">
            <h3>UPI Payments</h3>
            <div class="option">
                <img src="images/googlepay.jpg" alt="Google Pay">
                <span>Google Pay (UPI)</span>
                
            </div>
            <div class="option">
                <img src="images/phonepe.jpg" alt="PhonePe UPI">
                <span>PhonePe UPI</span>
            </div>
            <div class="option">
                <img src="images/paytm.jpg" alt="Paytm UPI">
                <span>Paytm UPI</span>
            </div>
        </div>

        <!-- Netbanking -->
        <div class="section">
            <h3>Netbanking</h3>
            <div class="option">
                <img src="images/HDFC.png" alt="HDFC">
                <span>HDFC Bank</span>
            </div>
            <div class="option">
                <img src="images/icici.jpg" alt="ICICI">
                <span>ICICI Bank</span>
            </div>
            <div class="option">
                <img src="images/sbi.png" alt="SBI">
                <span>SBI</span>
            </div>
            <div class="option">
                <img src="images/AXIS.png" alt="Axis Bank">
                <span>Axis Bank</span>
            </div>
        </div>

        <!-- COD -->
        <div class="section">
            <h3>Cash on Delivery</h3>
            <div class="option disabled">
                <img src="images/cash.png" alt="COD">
                <span>Pay by Cash / UPI on Delivery</span>
                <small>COD not available</small>
            </div>
        </div>

        <!-- Confirm payment form -->
        <form action="confirmPayment.jsp" method="post">
            <!-- hidden field to send amount to confirmPayment.jsp -->
            <input type="hidden" name="amount" value="<%= request.getParameter("amount") %>">
            <button type="submit" class="btn">Proceed to Pay</button>
        </form>
    </div>
</body>
</html>
