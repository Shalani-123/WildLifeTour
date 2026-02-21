<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Booking</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow-lg border-0 rounded-3">
        <div class="card-header bg-primary text-white text-center">
            <h3>Update Booking</h3>
        </div>
        <div class="card-body">
            <form action="UpdateBookingServlet" method="post">
                <!-- Hidden ID -->
                <input type="hidden" name="id" value="${bookingId}">

                <div class="mb-3">
                    <label class="form-label">User Name</label>
                    <input type="text" name="username" class="form-control" value="${username}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" value="${email}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Phone</label>
                    <input type="text" name="phone" class="form-control" value="${phone}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Package Name</label>
                    <input type="text" name="packageName" class="form-control" value="${packageName}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Days</label>
                    <input type="number" name="days" class="form-control" value="${days}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Amount (₹)</label>
                    <input type="number" step="0.01" name="amount" class="form-control" value="${amount}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="3" required>${description}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Status</label>
                    <select name="status" class="form-select" required>
                        <option value="Pending" ${status == "Pending" ? "selected" : ""}>Pending</option>
                        <option value="Confirmed" ${status == "Confirmed" ? "selected" : ""}>Confirmed</option>
                        <option value="Cancelled" ${status == "Cancelled" ? "selected" : ""}>Cancelled</option>
                    </select>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-success btn-lg">Update Booking</button>
                </div>
            </form>
        </div>
        <div class="card-footer text-center">
            <a href="adminDashbord.jsp" class="btn btn-secondary">Back to Dashboard</a>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
