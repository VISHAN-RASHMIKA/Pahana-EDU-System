<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pahana.model.Customer" %>
<%@ page import="com.pahana.model.Item" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>Calculate Bill - Pahana Edu Billing System</title>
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
    <h2>Calculate Bill</h2>
    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error"><%= request.getAttribute("error") %></div>
    <% } %>
    <% Customer customer = (Customer) request.getAttribute("customer"); %>
    <% List<Item> items = (List<Item>) request.getAttribute("items"); %>
    <p><strong>Customer:</strong> <%= customer.getName() %> (Account: <%= customer.getAccountNumber() %>)</p>
    <form action="calculateBill" method="post">
        <input type="hidden" name="accountNumber" value="<%= customer.getAccountNumber() %>">
        <label>Select Item:</label>
        <select name="itemId" required>
            <% for (Item item : items) { %>
            <option value="<%= item.getItemId() %>"><%= item.getName() %> (LKR <%= item.getUnitPrice() %>)</option>
            <% } %>
        </select>
        <label>Quantity:</label>
        <input type="number" name="quantity" min="1" required>
        <button type="submit" class="btn btn-primary">Calculate Bill</button>
    </form>
</div>
</body>
</html>