package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    private Connection con;

    private static final String INSERT_QUERY =
    		"INSERT INTO restaurant(RestaurantId,name,cuisineType,deliveryTime,address,adminUserId,rating,isActive) VALUES(?,?,?,?,?,?,?,?)";
    private static final String GET_QUERY =
            "SELECT * FROM restaurant WHERE restaurantId=?";

    private static final String GET_ALL_QUERY =
            "SELECT * FROM restaurant";

    private static final String UPDATE_QUERY =
            "UPDATE restaurant SET name=?,cuisineType=?,deliveryTime=?,address=?,adminUserId=?,rating=?,isActive=? WHERE restaurantId=?";

    private static final String DELETE_QUERY =
            "DELETE FROM restaurant WHERE restaurantId=?";

    public RestaurantDAOImpl() {
        con = DBConnection.getConnection();
    }

    @Override
    public int addRestaurant(Restaurant restaurant) {

        try {

            PreparedStatement ps = con.prepareStatement(INSERT_QUERY);

            ps.setInt(1, restaurant.getRestaurantId());
            ps.setString(2, restaurant.getName());
            ps.setString(3, restaurant.getCuisineType());
            ps.setInt(4, restaurant.getDeliveryTime());
            ps.setString(5, restaurant.getAddress());
            ps.setInt(6, restaurant.getAdminUserId());
            ps.setDouble(7, restaurant.getRating());
            ps.setBoolean(8, restaurant.isActive());
            
            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public Restaurant getRestaurant(int restaurantId) {

        Restaurant restaurant = null;

        try {

            PreparedStatement ps = con.prepareStatement(GET_QUERY);

            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                restaurant = new Restaurant();

                restaurant.setRestaurantId(rs.getInt("restaurantId"));
                restaurant.setName(rs.getString("name"));
                restaurant.setCuisineType(rs.getString("cuisineType"));
                restaurant.setDeliveryTime(rs.getInt("deliveryTime"));
                restaurant.setAddress(rs.getString("address"));
                restaurant.setAdminUserId(rs.getInt("adminUserId"));
                restaurant.setRating(rs.getDouble("rating"));
                restaurant.setActive(rs.getBoolean("isActive"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    @Override
    public List<Restaurant> getAllRestaurant() {

        List<Restaurant> list = new ArrayList<>();

        try {

            PreparedStatement ps = con.prepareStatement(GET_ALL_QUERY);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Restaurant restaurant = new Restaurant();

                restaurant.setRestaurantId(rs.getInt("restaurantId"));
                restaurant.setName(rs.getString("name"));
                restaurant.setCuisineType(rs.getString("cuisineType"));
                restaurant.setDeliveryTime(rs.getInt("deliveryTime"));
                restaurant.setAddress(rs.getString("address"));
                restaurant.setAdminUserId(rs.getInt("adminUserId"));
                restaurant.setRating(rs.getDouble("rating"));
                restaurant.setActive(rs.getBoolean("isActive"));
                restaurant.setImagePath(rs.getString("imagePath"));

                list.add(restaurant);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public int updateRestaurant(Restaurant restaurant) {

        try {

        	PreparedStatement ps = con.prepareStatement(UPDATE_QUERY);

        	ps.setString(1, restaurant.getName());
        	ps.setString(2, restaurant.getCuisineType());
        	ps.setInt(3, restaurant.getDeliveryTime());
        	ps.setString(4, restaurant.getAddress());
        	ps.setInt(5, restaurant.getAdminUserId());
        	ps.setDouble(6, restaurant.getRating());
        	ps.setBoolean(7, restaurant.isActive());
        	ps.setInt(8, restaurant.getRestaurantId());

        	return ps.executeUpdate();
           

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int deleteRestaurant(int restaurantId) {

        try {

            PreparedStatement ps = con.prepareStatement(DELETE_QUERY);

            ps.setInt(1, restaurantId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
}