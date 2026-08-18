package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import com.tap.DAO.UserDAO;
import com.tap.model.User;
import com.tap.utility.DBConnection;

public  class UserDAOImpl implements UserDAO{

	String INSERT_QUERY = "INSERT INTO user(userName,email,password,address,role,lastLoginTime,createDate)"
			+ " VALUES(?,?,?,?,?,?,?)"; 

	String GET_QUERY = "SELECT * FROM User where userId = ?";

	String GET_ALL_USERS_QUERY = "SELECT * FROM user";
	
	private static final String GET_BY_USERNAME_QUERY =
	        "SELECT * FROM user WHERE username = ?";
	private static final String GET_USER_BY_EMAIL =
	        "SELECT * FROM user WHERE email = ?";




	public int addUser(User user) {

	    Connection connection = DBConnection.getConnection();

	    try {
	        PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

	        pstmt.setString(1, user.getUserName());
	        pstmt.setString(2, user.getEmail());
	        pstmt.setString(3, user.getPasword());
	        pstmt.setString(4, user.getAddress());
	        pstmt.setString(5, user.getRole());
	        pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
	        pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

	        int i = pstmt.executeUpdate();

	        System.out.println(i);

	        return i;      // <-- THIS IS MISSING

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return 0;
	}

	@Override
	public User getUser(int userId) {

		User user=null;
		Connection connection = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = connection.prepareStatement(GET_QUERY);

			pstmt.setInt(1, userId);

			ResultSet rs = pstmt.executeQuery();

			while(rs.next()) {
				int id = rs.getInt("userId");
				String name = rs.getString("username");
				String email = rs.getString("email");
				String password = rs.getString("password");
				String address = rs.getString("address");
				String role = rs.getString("role");
				Timestamp createDate = rs.getTimestamp("createDate");
				Timestamp lastLoginDate = rs.getTimestamp("lastLoginTime");

				user = new User(id,name, email, password, address, role, createDate, lastLoginDate);
			}

			return user;


		} catch (SQLException e) {

			e.printStackTrace();
		}

		return null;
	}
	
	@Override
	public User getUserByEmail(String email) {

	    User user = null;
	    Connection con = DBConnection.getConnection();

	    try {

	        PreparedStatement pstmt =
	                con.prepareStatement(GET_USER_BY_EMAIL);

	        pstmt.setString(1, email);

	        ResultSet rs = pstmt.executeQuery();

	        if (rs.next()) {

	            user = new User();

	            user.setUserId(rs.getInt("userId"));
	            user.setUserName(rs.getString("username"));
	            user.setEmail(rs.getString("email"));
	            user.setPasword(rs.getString("password"));
	            user.setRole(rs.getString("role"));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return user;
	}

	
	
	@Override
	public List<User> getAllUser() {
		
		String GET_ALL_USER ="SELECT * FROM user";
		
		ArrayList<User> list = new ArrayList<User>();
		
		Connection connection = DBConnection.getConnection();
		
		try {
			Statement stmt = connection.createStatement();
			
			ResultSet rs = stmt.executeQuery(GET_ALL_USER);
			
			while(rs.next()) {
				User user = extractUserFRomResultSet(rs);
				list.add(user);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	
	@Override
	public void updateUser(User user) {
		
		String UPDATE_USER="UPDATE USER SET username = ?, password = ?, email = ?, address = ?, lastLoginTime = ?"
				+" Where userId = ?";
		Connection connection = DBConnection.getConnection();
		
		
		try {
			PreparedStatement pstmt = connection.prepareStatement(UPDATE_USER);
			
			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getEmail());
			pstmt.setString(3, user.getPasword());
			pstmt.setString(4, user.getAddress());
			pstmt.setTimestamp(5, new Timestamp(System.currentTimeMillis()));
			
			pstmt.setInt(6, user.getUserId());
			
			int i = pstmt.executeUpdate();
			System.out.println(i);


			
			
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		
		
		
	


	}
	
	


	@Override
	public void deleteUser(int userId) {
		String DELETE_QUERY = "DELETE FROM user WHERE userId=?";
		
		

		    Connection connection = DBConnection.getConnection();

		    try {

		        PreparedStatement pstmt =
		                connection.prepareStatement(DELETE_QUERY);

		        pstmt.setInt(1, userId);

		        int i = pstmt.executeUpdate();

		        System.out.println(i + " Row Deleted");

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }

		}
		

	public static User extractUserFRomResultSet(ResultSet rs) throws SQLException
	{
		
			int id = rs.getInt("userId");
			String name = rs.getString("username");
			String email = rs.getString("email");
			String password = rs.getString("password");
			String address = rs.getString("address");
			String role = rs.getString("role");
			Timestamp createDate = rs.getTimestamp("createDate");
			Timestamp lastLoginDate = rs.getTimestamp("lastLoginTime");

			User user = new User(id,name, email, password, address, role, createDate, lastLoginDate);
			
			return user;
		
	}
	@Override
	public User getUserByUsername(String username) {

	    Connection connection = DBConnection.getConnection();
	    User user = null;

	    try {
	        PreparedStatement pstmt =
	                connection.prepareStatement(GET_BY_USERNAME_QUERY);

	        pstmt.setString(1, username);

	        ResultSet rs = pstmt.executeQuery();

	        if (rs.next()) {
	            user = new User();

	            user.setUserId(rs.getInt("userId"));
	            user.setUserName(rs.getString("username"));
	            user.setEmail(rs.getString("email"));
	            user.setPasword(rs.getString("password"));
	            user.setRole(rs.getString("role"));
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return user;
	}

	
	@Override
	public int addUSer(User user) {
		// TODO Auto-generated method stub
		return 0;
	}

}
