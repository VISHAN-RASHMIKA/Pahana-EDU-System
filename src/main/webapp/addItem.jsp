<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Item - Pahana Edu Billing System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Add New Item</h2>
<% if (request.getAttribute("error") != null) { %>
<p style="color: red;"><%= request.getAttribute("error") %></p>
<% } %>
<form action="addItem" method="post">
    <label>Item ID: </label><input type="text" name="itemId" required><br>
    <label>Name: </label><input type="text" name="name" required><br>
    <label>Unit Price: </label><input type="number" step="0.01" name="unitPrice" required><br>
    <input type="submit" value="Add Item">
</form>
<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>