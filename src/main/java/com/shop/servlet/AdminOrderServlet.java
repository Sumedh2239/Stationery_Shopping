package com.shop.servlet;

import com.shop.model.*;
import com.shop.service.AdminService;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Order> orders = AdminService.getAllOrders();
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("admin/manage-orders.jsp").forward(request, response);
    }
}
