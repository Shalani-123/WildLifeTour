<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Package</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 450px;
            margin: 80px auto;
            padding: 20px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
        }
        input, select {
            width: 100%;
            padding: 12px;
            margin: 8px 0 18px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
        }
        select {
            cursor: pointer;
        }
        .btn {
            background: #007bff;
            color: white;
            border: none;
            padding: 12px;
            width: 100%;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Book Your Package</h2>
    <form action="payment.jsp" method="post">
        <label for="name">Full Name</label>
        <input type="text" name="name" id="name" placeholder="Enter your name" required>

        <label for="email">Email</label>
        <input type="email" name="email" id="email" placeholder="Enter your email" required>

        <label for="phone">Phone</label>
        <input type="text" name="phone" id="phone" placeholder="Enter your phone number" required>

        <label for="package">Select Package</label>
        <select name="packageName" id="package" required onchange="setAmount(this.value)">
            <option value="">-- Select Package --</option>
            <option value="Goa Beach Tour">Goa Beach Tour - ₹12000</option>
            <option value="Manali Adventure">Manali Adventure - ₹15000</option>
            <option value="Kerala Backwaters">Kerala Backwaters - ₹18000</option>
        </select>

        <!-- hidden field to carry package price -->
        <input type="hidden" id="amount" name="amount">

        <button type="submit" class="btn">Proceed to Payment</button>
    </form>
</div>

<script>
    function setAmount(pkg) {
        let price = 0;
        if (pkg === "Goa Beach Tour") price = 12000;
        else if (pkg === "Manali Adventure") price = 15000;
        else if (pkg === "Kerala Backwaters") price = 18000;
        document.getElementById("amount").value = price;
    }
</script>

</body>
</html>
