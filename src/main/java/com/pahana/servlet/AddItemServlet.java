package com.pahana.servlet;

import com.pahana.dao.ItemDAO;
import com.pahana.model.Item;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/addItem")
public class AddItemServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String itemId = request.getParameter("itemId");
        String name = request.getParameter("name");
        double unitPrice = Double.parseDouble(request.getParameter("unitPrice"));

        if (itemId.isEmpty() || name.isEmpty()) {
            request.setAttribute("error", "Item ID and Name are required");
            request.getRequestDispatcher("addItem.jsp").forward(request, response);
            return;
        }

        Item item = new Item(itemId, name, unitPrice);
        ItemDAO itemDAO = new ItemDAO();

        if (itemDAO.addItem(item)) {
            request.setAttribute("message", "Item added successfully");
            request.getRequestDispatcher("dashboard.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Failed to add item");
            request.getRequestDispatcher("addItem.jsp").forward(request, response);
        }
    }
}