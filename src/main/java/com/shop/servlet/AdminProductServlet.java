package com.shop.servlet;

import com.shop.model.Product;
import com.shop.service.ProductService;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String desc = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            String image = request.getParameter("image");

            Product p = new Product();
            p.setName(name);
            p.setDescription(desc);
            p.setPrice(price);
            p.setImage(image);

            ProductService.addProduct(p);
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            ProductService.deleteProduct(id);
        }

        response.sendRedirect("manage-products.jsp");
    }
}
