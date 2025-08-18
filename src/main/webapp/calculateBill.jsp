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
<h2>Calculate Bill</h2>
<% if (request.getAttribute("error") != null) { %>
<p style="color: red;"><%= request.getAttribute("error") %></p>
<% } %>
<% Customer customer = (Customer) request.getAttribute("customer"); %>
<% List<Item> items = (List<Item>) request.getAttribute("items"); %>
<p>Customer: <%= customer.getName() %> (Account: <%= customer.getAccountNumber() %>)</p>
<form action="calculateBill" method="post">
    <input type="hidden" name="accountNumber" value="<%= customer.getAccountNumber() %>">
    <label>Select Item: </label>
    <select name="itemId" required>
        <% for (Item item : items) { %>
        <option value="<%= item.getItemId() %>"><%= item.getName() %> (LKR <%= item.getUnitPrice() %>)</option>
        <% } %>
    </select><br>
    <label>Quantity: </label><input type="number" name="quantity" min="1" required><br>
    <input type="submit" value="Calculate Bill">
</form>
<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>