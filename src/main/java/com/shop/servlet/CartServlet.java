package com.shop.servlet;

import com.shop.model.Product;
import com.shop.model.CartItem;
import com.shop.service.ProductService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@SuppressWarnings("unchecked")
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        String addId = request.getParameter("add");
        String removeId = request.getParameter("remove");

        if (addId != null) {
            int id = Integer.parseInt(addId);
            Product product = ProductService.getProductById(id);
            boolean exists = false;

            for (CartItem item : cart) {
                if (item.getProduct().getId() == id) {
                    item.setQuantity(item.getQuantity() + 1);
                    exists = true;
                    break;
                }
            }

            if (!exists) {
                cart.add(new CartItem(product, 1));
            }
        } else if (removeId != null) {
            int id = Integer.parseInt(removeId);
            cart.removeIf(item -> item.getProduct().getId() == id);
        }

        session.setAttribute("cart", cart);
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }
}
