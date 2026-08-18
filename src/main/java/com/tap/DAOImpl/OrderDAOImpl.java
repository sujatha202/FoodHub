package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.List;

import com.tap.DAO.OrderTableDAO;
import com.tap.model.Order;
import com.tap.model.OrderTable;
import com.tap.utility.DBConnection;

public class OrderDAOImpl implements OrderTableDAO {

    private static final String INSERT_QUERY =
            "INSERT INTO orders(userId, restaurantId, deliveryAddress, phoneNumber, paymentMode, totalAmount, status, orderDate) VALUES(?,?,?,?,?,?,?,?)";


    @Override
    public boolean addOrder(Order order) {

        boolean result = false;

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(INSERT_QUERY);

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getRestaurantId());
            ps.setString(3, order.getDeliveryAddress());
            ps.setString(4, order.getPhoneNumber());
            ps.setString(5, order.getPaymentMode());
            ps.setDouble(6, order.getTotalAmount());
            ps.setString(7, order.getStatus());
            ps.setTimestamp(8, order.getOrderDate());


            int rows = ps.executeUpdate();

            if(rows > 0) {
                result = true;
            }


        } catch(Exception e) {

            e.printStackTrace();

        }

        return result;
    }


	@Override
	public int addOrder(OrderTable order) {
		// TODO Auto-generated method stub
		return 0;
	}


	@Override
	public OrderTable getOrder(int orderId) {
		// TODO Auto-generated method stub
		return null;
	}


	@Override
	public List<OrderTable> getAllOrders() {
		// TODO Auto-generated method stub
		return null;
	}


	@Override
	public int updateOrder(OrderTable order) {
		// TODO Auto-generated method stub
		return 0;
	}


	@Override
	public int deleteOrder(int orderId) {
		// TODO Auto-generated method stub
		return 0;
	}

}