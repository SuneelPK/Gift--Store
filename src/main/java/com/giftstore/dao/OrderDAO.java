package com.giftstore.dao;

import com.giftstore.model.Order;
import com.giftstore.model.OrderItem;
import java.util.List;

public interface OrderDAO {

    // Place new order
    int placeOrder(Order order);
    
    


    // Add items to order
    boolean addOrderItems(List<OrderItem> items);

    // Get order by ID
    Order getOrderById(int orderId);

    // Get all orders by user
    List<Order> getOrdersByUser(int userId);

    // Get all orders (admin)
    List<Order> getAllOrders();

    // Update order status (admin)
    boolean updateOrderStatus(int orderId, String status);

    // Get order items by order ID
    List<OrderItem> getOrderItems(int orderId);

	void cancelOrder(int orderId);
}