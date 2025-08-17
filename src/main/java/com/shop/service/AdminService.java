package com.shop.service;

import com.shop.model.Order;
import com.shop.model.OrderItem;
import com.shop.util.DBConnection;

import java.sql.*;
import java.util.*;

public class AdminService {
    public static List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM orders ORDER BY order_date DESC";
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int orderId = rs.getInt("id");
                String email = rs.getString("customer_email");
                double total = rs.getDouble("total_amount");

                List<OrderItem> items = new ArrayList<>();
                String itemSQL = "SELECT * FROM order_items WHERE order_id = ?";
                PreparedStatement ps = conn.prepareStatement(itemSQL);
                ps.setInt(1, orderId);
                ResultSet itemRs = ps.executeQuery();
                while (itemRs.next()) {
                    items.add(new OrderItem(
                        itemRs.getInt("product_id"),
                        itemRs.getInt("quantity"),
                        itemRs.getDouble("price")));
                }

                list.add(new Order(email, items, total));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
