<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Package</title>
</head>
<body>
    <h2>Add New Tourist Package</h2>
    <form action="<%= request.getContextPath() %>/PackageController" method="post">
        <input type="hidden" name="action" value="add">

        <label>Package Name:</label>
        <input type="text" name="name" required><br><br>

        <label>Description:</label>
        <textarea name="description" required></textarea><br><br>

        <label>Days:</label>
        <input type="number" name="days" required><br><br>

        <label>Price:</label>
        <input type="text" name="price" required><br><br>

        <input type="submit" value="Add Package">
    </form>
</body>
</html>
