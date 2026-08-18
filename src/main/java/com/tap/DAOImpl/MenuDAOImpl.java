package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.model.Menu;
import com.tap.utility.DBConnection;



public class MenuDAOImpl implements MenuDAO {

    private Connection con;

    private static final String INSERT_QUERY =
            "INSERT INTO menu(rsestaurantId,itemName,description,price,isAvailable,category,createdAt,updatedAt,deletedAt) VALUES(?,?,?,?,?,?,?,?,?)";

    private static final String GET_QUERY =
            "SELECT * FROM menu WHERE menuId=?";

    private static final String GET_ALL_QUERY =
            "SELECT * FROM menu";

    private static final String UPDATE_QUERY =
            "UPDATE menu SET restaurantId=?,itemName=?,description=?,price=?,isAvailable=?,category=?,createdAt=?,updatedAt=?,deletedAt=? WHERE menuId=?";

    private static final String DELETE_QUERY =
            "DELETE FROM menu WHERE menuId=?";
    private static final String GET_MENU_BY_RESTAURANT =
    	    "SELECT * FROM menu WHERE restaurantId = ?";
    public MenuDAOImpl() {
        con = DBConnection.getConnection();
    }

    @Override
    public int addMenu(Menu menu) {

        try {

            PreparedStatement ps = con.prepareStatement(INSERT_QUERY);

            ps.setInt(1, menu.getRestaurantId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setBoolean(5, menu.isAvailable());
            ps.setString(6, menu.getCategory());
            ps.setTimestamp(7, menu.getCreatedAt());
            ps.setTimestamp(8, menu.getUpdatedAt());
            ps.setTimestamp(9, menu.getDeletedAt());
     
            

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public Menu getMenu(int menuId) {

        Menu menu = null;

        try {

            PreparedStatement ps = con.prepareStatement(GET_QUERY);

            ps.setInt(1, menuId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                menu = new Menu();

                menu.setMenuId(rs.getInt("menuId"));
                menu.setRestaurantId(rs.getInt("restaurantId"));
                menu.setItemName(rs.getString("itemName"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setAvailable(rs.getBoolean("isAvailable"));
                menu.setCategory(rs.getString("category"));
                menu.setCreatedAt(rs.getTimestamp("createdAt"));
                menu.setUpdatedAt(rs.getTimestamp("updatedAt"));
                menu.setDeletedAt(rs.getTimestamp("deletedAt"));
                menu.setImagePath(rs.getString("imagePath"));  
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public List<Menu> getAllMenus() {

        List<Menu> list = new ArrayList<>();

        try {

            PreparedStatement ps = con.prepareStatement(GET_ALL_QUERY);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("menuId"));
                menu.setRestaurantId(rs.getInt("restaurantId"));
                menu.setItemName(rs.getString("itemName"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setAvailable(rs.getBoolean("isAvailable"));
                menu.setCategory(rs.getString("category"));
                menu.setCreatedAt(rs.getTimestamp("createdAt"));
                menu.setUpdatedAt(rs.getTimestamp("updatedAt"));
                menu.setDeletedAt(rs.getTimestamp("deletedAt"));
                menu.setImagePath(rs.getString("imagePath"));

                list.add(menu);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public int updateMenu(Menu menu) {

        try {

            PreparedStatement ps = con.prepareStatement(UPDATE_QUERY);

            ps.setInt(1, menu.getRestaurantId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setBoolean(5, menu.isAvailable());
            ps.setString(6, menu.getCategory());
            ps.setTimestamp(7, menu.getCreatedAt());
            ps.setTimestamp(8, menu.getUpdatedAt());
            ps.setTimestamp(9, menu.getDeletedAt());
            ps.setInt(10, menu.getMenuId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    @Override
    public List<Menu> getAllMenusByRestaurant(int restaurantId) {

        List<Menu> list = new ArrayList<>();

        try {
            PreparedStatement ps = con.prepareStatement(GET_MENU_BY_RESTAURANT);
            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("menuId"));
                menu.setRestaurantId(rs.getInt("restaurantId"));
                menu.setItemName(rs.getString("itemName"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setAvailable(rs.getBoolean("isAvailable"));
                menu.setCategory(rs.getString("category"));
                menu.setCreatedAt(rs.getTimestamp("createdAt"));
                menu.setUpdatedAt(rs.getTimestamp("updatedAt"));
                menu.setDeletedAt(rs.getTimestamp("deletedAt"));
                menu.setImagePath(rs.getString("imagePath"));

                list.add(menu);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
    
    
    

    @Override
    public int deleteMenu(int menuId) {

        try {

            PreparedStatement ps = con.prepareStatement(DELETE_QUERY);

            ps.setInt(1, menuId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
}