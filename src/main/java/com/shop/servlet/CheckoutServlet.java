package com.shop.servlet;

import com.shop.model.CartItem;
import com.shop.model.Order;
import com.shop.model.OrderItem;
import com.shop.service.OrderService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        String email = (String) session.getAttribute("userEmail"); // Set this during login

        if (cart == null || cart.isEmpty() || email == null) {
            response.sendRedirect("cart.jsp");
            return;
        }

        List<OrderItem> orderItems = new ArrayList<>();
        double total = 0;

        for (CartItem item : cart) {
            int pid = item.getProduct().getId();
            int qty = item.getQuantity();
            double price = item.getProduct().getPrice();
            total += price * qty;
            orderItems.add(new OrderItem(pid, qty, price));
        }

        Order order = new Order(email, orderItems, total);
        boolean success = OrderService.placeOrder(order);

        if (success) {
            session.removeAttribute("cart");
            response.sendRedirect("index.jsp?order=success");
        } else {
            request.setAttribute("error", "Order failed. Please try again.");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }
}
