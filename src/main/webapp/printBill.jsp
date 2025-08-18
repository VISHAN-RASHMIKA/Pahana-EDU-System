<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.pahana.model.Bill" %>
<%@ page import="com.pahana.model.Customer" %>
<%@ page import="com.pahana.model.Item" %>
<html>
<head>
    <title>Print Bill - Pahana Edu Billing System</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function printBill() {
            window.print();
        }
    </script>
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
    <h2>Bill Details</h2>
    <% Customer customer = (Customer) request.getAttribute("customer"); %>
    <% Bill bill = (Bill) request.getAttribute("bill"); %>
    <% Item item = (Item) request.getAttribute("item"); %>
    <% int quantity = (Integer) request.getAttribute("quantity"); %>
    <p><strong>Customer:</strong> <%= customer.getName() %> (Account: <%= customer.getAccountNumber() %>)</p>
    <p><strong>Item:</strong> <%= item.getName() %></p>
    <p><strong>Unit Price:</strong> LKR <%= item.getUnitPrice() %></p>
    <p><strong>Quantity:</strong> <%= quantity %></p>
    <p><strong>Total Amount:</strong> LKR <%= bill.getTotalAmount() %></p>
    <p><strong>Bill Date:</strong> <%= bill.getBillDate() %></p>
    <button onclick="printBill()" class="btn btn-primary">Print Bill</button>
</div>
</body>
</html>