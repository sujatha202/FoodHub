package com.tap.DAO;

import java.util.List;

import com.tap.model.Order;
import com.tap.model.OrderTable;

public interface OrderTableDAO {

    int addOrder(OrderTable order);

    OrderTable getOrder(int orderId);

    List<OrderTable> getAllOrders();

    int updateOrder(OrderTable order);

    int deleteOrder(int orderId);

	boolean addOrder(Order order);
}