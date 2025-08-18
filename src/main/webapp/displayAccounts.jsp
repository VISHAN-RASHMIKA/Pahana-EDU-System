<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pahana.model.Customer" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>Display Accounts - Pahana Edu Billing System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<h2>Customer Accounts</h2>
<% List<Customer> customers = (List<Customer>) request.getAttribute("customers"); %>
<% if (customers == null || customers.isEmpty()) { %>
<p>No customers found.</p>
<% } else { %>
<table border="1">
    <tr>
        <th>Account Number</th>
        <th>Name</th>
        <th>Address</th>
        <th>Telephone</th>
        <th>Units Consumed</th>
        <th>Actions</th>
    </tr>
    <% for (Customer customer : customers) { %>
    <tr>
        <td><%= customer.getAccountNumber() %></td>
        <td><%= customer.getName() %></td>
        <td><%= customer.getAddress() %></td>
        <td><%= customer.getTelephone() %></td>
        <td><%= customer.getUnitsConsumed() %></td>
        <td><a href="editCustomer?accountNumber=<%= customer.getAccountNumber() %>">Edit</a></td>
    </tr>
    <% } %>
</table>
<% } %>
<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>