package com.giftstore.dao.impl;

import com.giftstore.dao.OrderDAO;
import com.giftstore.model.Order;
import com.giftstore.model.OrderItem;
import com.giftstore.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAOImpl implements OrderDAO {

    // ── Place New Order ────────────────────────────────────────
    @Override
    public int placeOrder(Order order) {
        String sql = "INSERT INTO orders " +
                     "(user_id, total_amount, delivery_name, " +
                     "delivery_phone, delivery_address, " +
                     "delivery_city, delivery_state, " +
                     "delivery_pincode, payment_method) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql,
                    Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1,    order.getUserId());
            ps.setBigDecimal(2, order.getTotalAmount());
            ps.setString(3, order.getDeliveryName());
            ps.setString(4, order.getDeliveryPhone());
            ps.setString(5, order.getDeliveryAddress());
            ps.setString(6, order.getDeliveryCity());
            ps.setString(7, order.getDeliveryState());
            ps.setString(8, order.getDeliveryPincode());
            ps.setString(9, order.getPaymentMethod());
            ps.executeUpdate();

            // Get the generated order ID
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                int orderId = rs.getInt(1);
                con.close();
                return orderId;
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("placeOrder error: "
                               + e.getMessage());
        }
        return -1;
    }

    // ── Add Order Items ────────────────────────────────────────
    @Override
    public boolean addOrderItems(List<OrderItem> items) {
        String sql = "INSERT INTO order_items " +
                     "(order_id, product_id, quantity, " +
                     "unit_price, subtotal) " +
                     "VALUES (?, ?, ?, ?, ?)";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            for (OrderItem item : items) {
                ps.setInt(1,        item.getOrderId());
                ps.setInt(2,        item.getProductId());
                ps.setInt(3,        item.getQuantity());
                ps.setBigDecimal(4, item.getUnitPrice());
                ps.setBigDecimal(5, item.getSubtotal());
                ps.addBatch();
            }
            ps.executeBatch();
            con.close();
            return true;
        } catch (SQLException e) {
            System.out.println("addOrderItems error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Get Order By ID ────────────────────────────────────────
    @Override
    public Order getOrderById(int orderId) {
        String sql = "SELECT o.*, u.full_name AS user_full_name " +
                     "FROM orders o " +
                     "JOIN users u ON o.user_id = u.user_id " +
                     "WHERE o.order_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Order order = mapOrder(rs);
                con.close();
                return order;
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getOrderById error: "
                               + e.getMessage());
        }
        return null;
    }

    // ── Get Orders By User ─────────────────────────────────────
    @Override
    public List<Order> getOrdersByUser(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.full_name AS user_full_name " +
                     "FROM orders o " +
                     "JOIN users u ON o.user_id = u.user_id " +
                     "WHERE o.user_id=? " +
                     "ORDER BY o.order_date DESC";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                orders.add(mapOrder(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getOrdersByUser error: "
                               + e.getMessage());
        }
        return orders;
    }

    // ── Get All Orders (Admin) ─────────────────────────────────
    @Override
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.full_name AS user_full_name " +
                     "FROM orders o " +
                     "JOIN users u ON o.user_id = u.user_id " +
                     "ORDER BY o.order_date DESC";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                orders.add(mapOrder(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getAllOrders error: "
                               + e.getMessage());
        }
        return orders;
    }

    // ── Update Order Status ────────────────────────────────────
    @Override
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE orders SET status=? " +
                     "WHERE order_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2,    orderId);
            int rows = ps.executeUpdate();
            con.close();
            return rows > 0;
        } catch (SQLException e) {
            System.out.println("updateOrderStatus error: "
                               + e.getMessage());
            return false;
        }
    }

    // ── Get Order Items ────────────────────────────────────────
    @Override
    public List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT oi.*, p.name AS product_name, " +
                     "p.image_url AS product_image " +
                     "FROM order_items oi " +
                     "JOIN products p " +
                     "ON oi.product_id = p.product_id " +
                     "WHERE oi.order_id=?";
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                items.add(mapOrderItem(rs));
            }
            con.close();
        } catch (SQLException e) {
            System.out.println("getOrderItems error: "
                               + e.getMessage());
        }
        return items;
    }

    // ── Helper: Map ResultSet to Order Object ──────────────────
    private Order mapOrder(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setOrderId(rs.getInt("order_id"));
        order.setUserId(rs.getInt("user_id"));
        order.setUserFullName(rs.getString("user_full_name"));
        order.setOrderDate(rs.getTimestamp("order_date"));
        order.setTotalAmount(rs.getBigDecimal("total_amount"));
        order.setDeliveryName(rs.getString("delivery_name"));
        order.setDeliveryPhone(rs.getString("delivery_phone"));
        order.setDeliveryAddress(rs.getString("delivery_address"));
        order.setDeliveryCity(rs.getString("delivery_city"));
        order.setDeliveryState(rs.getString("delivery_state"));
        order.setDeliveryPincode(rs.getString("delivery_pincode"));
        order.setStatus(rs.getString("status"));
        order.setPaymentMethod(rs.getString("payment_method"));
        order.setPaymentStatus(rs.getString("payment_status"));
        return order;
    }

    // ── Helper: Map ResultSet to OrderItem Object ──────────────
    private OrderItem mapOrderItem(ResultSet rs)
                                   throws SQLException {
        OrderItem item = new OrderItem();
        item.setOrderItemId(rs.getInt("order_item_id"));
        item.setOrderId(rs.getInt("order_id"));
        item.setProductId(rs.getInt("product_id"));
        item.setProductName(rs.getString("product_name"));
        item.setProductImage(rs.getString("product_image"));
        item.setQuantity(rs.getInt("quantity"));
        item.setUnitPrice(rs.getBigDecimal("unit_price"));
        item.setSubtotal(rs.getBigDecimal("subtotal"));
        return item;
    }

	@Override
	public void cancelOrder(int orderId) {
		// TODO Auto-generated method stub
		
	}
}