package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderTableDAO;
import com.tap.model.Order;
import com.tap.model.OrderTable;
import com.tap.utility.DBConnection;

public class OrderTableDAOImpl implements OrderTableDAO {

	private Connection con;

	private static final String INSERT_QUERY =
			"INSERT INTO ordertable(userId,restaurantId,totalAmount,status,paymentMode,createdAt,updatedAt) VALUES(?,?,?,?,?,?,?)";

	private static final String GET_QUERY =
			"SELECT * FROM ordertable WHERE orderId=?";

	private static final String GET_ALL_QUERY =
			"SELECT * FROM ordertable";

	private static final String UPDATE_QUERY =
			"UPDATE ordertable SET userId=?,restaurantId=?,totalAmount=?,status=?,paymentMode=?,createdAt=?,updatedAt=? WHERE orderId=?";

	private static final String DELETE_QUERY =
			"DELETE FROM ordertable WHERE orderId=?";

	public OrderTableDAOImpl() {
		con = DBConnection.getConnection();
	}

	@Override
	public int addOrder(OrderTable order) {

		try {

			PreparedStatement ps = con.prepareStatement(INSERT_QUERY);

			ps.setInt(1, order.getUserId());
			ps.setInt(2, order.getRestaurantId());
			ps.setDouble(3, order.getTotalAmount());
			ps.setString(4, order.getStatus());
			ps.setString(5, order.getPaymentMode());
			ps.setTimestamp(6, order.getCreatedAt());
			ps.setTimestamp(7, order.getUpdatedAt());

			return ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

	@Override
	public OrderTable getOrder(int orderId) {

		OrderTable order = null;

		try {

			PreparedStatement ps = con.prepareStatement(GET_QUERY);

			ps.setInt(1, orderId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				order = new OrderTable();

				order.setOrderId(rs.getInt("orderId"));
				order.setUserId(rs.getInt("userId"));
				order.setRestaurantId(rs.getInt("restaurantId"));
				order.setTotalAmount(rs.getDouble("totalAmount"));
				order.setStatus(rs.getString("status"));
				order.setPaymentMode(rs.getString("paymentMode"));
				order.setCreatedAt(rs.getTimestamp("createdAt"));
				order.setUpdatedAt(rs.getTimestamp("updatedAt"));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return order;
	}

	@Override
	public List<OrderTable> getAllOrders() {

		List<OrderTable> list = new ArrayList<>();

		try {

			PreparedStatement ps = con.prepareStatement(GET_ALL_QUERY);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				OrderTable order = new OrderTable();

				order.setOrderId(rs.getInt("orderId"));
				order.setUserId(rs.getInt("userId"));
				order.setRestaurantId(rs.getInt("restaurantId"));
				order.setTotalAmount(rs.getDouble("totalAmount"));
				order.setStatus(rs.getString("status"));
				order.setPaymentMode(rs.getString("paymentMode"));
				order.setCreatedAt(rs.getTimestamp("createdAt"));
				order.setUpdatedAt(rs.getTimestamp("updatedAt"));

				list.add(order);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public int updateOrder(OrderTable order) {

		try {

			PreparedStatement ps = con.prepareStatement(UPDATE_QUERY);

			ps.setInt(1, order.getUserId());
			ps.setInt(2, order.getRestaurantId());
			ps.setDouble(3, order.getTotalAmount());
			ps.setString(4, order.getStatus());
			ps.setString(5, order.getPaymentMode());
			ps.setTimestamp(6, order.getCreatedAt());
			ps.setTimestamp(7, order.getUpdatedAt());
			ps.setInt(8, order.getOrderId());

			return ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

	@Override
	public int deleteOrder(int orderId) {

		try {

			PreparedStatement ps = con.prepareStatement(DELETE_QUERY);

			ps.setInt(1, orderId);

			return ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return 0;
	}

	@Override
	public boolean addOrder(Order order) {
		// TODO Auto-generated method stub
		return false;
	}
}