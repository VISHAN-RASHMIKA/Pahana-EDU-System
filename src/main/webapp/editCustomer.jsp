<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pahana.model.Customer" %>
<html>
<head>
    <title>Edit Customer - Pahana Edu Billing System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<nav class="navbar">
    <div class="container">
        <span>Pahana Edu Billing System</span>
        <div>
            <a href="dashboard.jsp" class="btn btn-primary">Back to Dashboard</a>
            <a href="logout" class="btn btn-danger">Logout</a>
        </div>
    </div>
</nav>
<div class="card">
    <h2>Edit Customer</h2>
    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error"><%= request.getAttribute("error") %></div>
    <% } %>
    <% Customer customer = (Customer) request.getAttribute("customer"); %>
    <form action="editCustomer" method="post">
        <input type="hidden" name="accountNumber" value="<%= customer.getAccountNumber() %>">
        <label>Name:</label>
        <input type="text" name="name" value="<%= customer.getName() %>" required>
        <label>Address:</label>
        <input type="text" name="address" value="<%= customer.getAddress() %>" required>
        <label>Telephone:</label>
        <input type="text" name="telephone" value="<%= customer.getTelephone() %>" required>
        <label>Units Consumed:</label>
        <input type="number" name="unitsConsumed" value="<%= customer.getUnitsConsumed() %>" required>
        <button type="submit" class="btn btn-primary">Update Customer</button>
    </form>
</div>
</body>
</html>