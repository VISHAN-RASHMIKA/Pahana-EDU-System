//package com.pahana.servlet;
//
//import com.pahana.dao.BillDAO;
//import com.pahana.dao.CustomerDAO;
//import com.pahana.dao.ItemDAO;
//import com.pahana.model.Bill;
//import com.pahana.model.Customer;
//import com.pahana.model.Item;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import java.io.IOException;
//import java.util.List;
//
//@WebServlet("/calculateBill")
//public class CalculateBillServlet extends HttpServlet {
//    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String accountNumber = request.getParameter("accountNumber");
//        CustomerDAO customerDAO = new CustomerDAO();
//        ItemDAO itemDAO = new ItemDAO();
//        Customer customer = customerDAO.getCustomer(accountNumber);
//        List<Item> items = itemDAO.getAllItems();
//        if (customer != null) {
//            request.setAttribute("customer", customer);
//            request.setAttribute("items", items);
//            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
//        } else {
//            request.setAttribute("error", "Customer not found");
//            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
//        }
//    }
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String accountNumber = request.getParameter("accountNumber");
//        String itemId = request.getParameter("itemId");
//        int quantity = Integer.parseInt(request.getParameter("quantity"));
//
//        CustomerDAO customerDAO = new CustomerDAO();
//        ItemDAO itemDAO = new ItemDAO();
//        BillDAO billDAO = new BillDAO();
//
//        Customer customer = customerDAO.getCustomer(accountNumber);
//        Item item = itemDAO.getItem(itemId);
//
//        if (customer == null || item == null) {
//            request.setAttribute("error", "Invalid customer or item");
//            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
//            return;
//        }
//
//        double totalAmount = item.getUnitPrice() * quantity;
//        Bill bill = new Bill(0, accountNumber, totalAmount, new java.util.Date());
//        if (billDAO.addBill(bill)) {
//            request.setAttribute("bill", bill);
//            request.setAttribute("customer", customer);
//            request.setAttribute("item", item);
//            request.setAttribute("quantity", quantity);
//            request.getRequestDispatcher("printBill.jsp").forward(request, response);
//        } else {
//            request.setAttribute("error", "Failed to generate bill");
//            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
//        }
//    }
//}



package com.pahana.servlet;

import com.pahana.dao.BillDAO;
import com.pahana.dao.CustomerDAO;
import com.pahana.dao.ItemDAO;
import com.pahana.model.Bill;
import com.pahana.model.Customer;
import com.pahana.model.Item;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/calculateBill")
public class CalculateBillServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accountNumber = request.getParameter("accountNumber");
        if (accountNumber == null || accountNumber.trim().isEmpty()) {
            request.setAttribute("error", "Account number is missing");
            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
            return;
        }
        CustomerDAO customerDAO = new CustomerDAO();
        ItemDAO itemDAO = new ItemDAO();
        Customer customer = customerDAO.getCustomer(accountNumber.trim());
        List<Item> items = itemDAO.getAllItems();
        if (customer != null) {
            request.setAttribute("customer", customer);
            request.setAttribute("items", items);
            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Customer not found for account number: " + accountNumber);
            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accountNumber = request.getParameter("accountNumber");
        String itemId = request.getParameter("itemId");
        int quantity;
        try {
            quantity = Integer.parseInt(request.getParameter("quantity"));
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid quantity value");
            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
            return;
        }

        CustomerDAO customerDAO = new CustomerDAO();
        ItemDAO itemDAO = new ItemDAO();
        BillDAO billDAO = new BillDAO();

        Customer customer = customerDAO.getCustomer(accountNumber.trim());
        Item item = itemDAO.getItem(itemId);

        if (customer == null || item == null) {
            request.setAttribute("error", "Invalid customer or item");
            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
            return;
        }

        double totalAmount = item.getUnitPrice() * quantity;
        Bill bill = new Bill(0, accountNumber, totalAmount, new java.util.Date());
        if (billDAO.addBill(bill)) {
            request.setAttribute("bill", bill);
            request.setAttribute("customer", customer);
            request.setAttribute("item", item);
            request.setAttribute("quantity", quantity);
            request.getRequestDispatcher("printBill.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Failed to generate bill");
            request.getRequestDispatcher("calculateBill.jsp").forward(request, response);
        }
    }
}