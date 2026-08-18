package com.tap.model;

import java.sql.Timestamp;

public class Order {

    private int orderId;
    private int userId;
    private int restaurantId;
    private double totalAmount;
    private String status;
    private String paymentMode;
    private String deliveryAddress;
    private String phoneNumber;
    private Timestamp orderDate;

    // Default Constructor
    public Order() {

    }

    // Parameterized Constructor
    public Order(int orderId, int userId, int restaurantId, double totalAmount,
                 String status, String paymentMode, String deliveryAddress,
                 String phoneNumber, Timestamp orderDate) {

        this.orderId = orderId;
        this.userId = userId;
        this.restaurantId = restaurantId;
        this.totalAmount = totalAmount;
        this.status = status;
        this.paymentMode = paymentMode;
        this.deliveryAddress = deliveryAddress;
        this.phoneNumber = phoneNumber;
        this.orderDate = orderDate;
    }
    

    // Getters and Setters

    public Order(int userId, int restaurantId, double totalAmount, String status, String paymentMode,
			String deliveryAddress, String phoneNumber, Timestamp orderDate) {
		super();
		this.userId = userId;
		this.restaurantId = restaurantId;
		this.totalAmount = totalAmount;
		this.status = status;
		this.paymentMode = paymentMode;
		this.deliveryAddress = deliveryAddress;
		this.phoneNumber = phoneNumber;
		this.orderDate = orderDate;
	}

	public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPaymentMode() {
        return paymentMode;
    }

    public void setPaymentMode(String paymentMode) {
        this.paymentMode = paymentMode;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }

    public void setDeliveryAddress(String deliveryAddress) {
        this.deliveryAddress = deliveryAddress;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    @Override
    public String toString() {
        return "Order [orderId=" + orderId
                + ", userId=" + userId
                + ", restaurantId=" + restaurantId
                + ", totalAmount=" + totalAmount
                + ", status=" + status
                + ", paymentMode=" + paymentMode
                + ", deliveryAddress=" + deliveryAddress
                + ", phoneNumber=" + phoneNumber
                + ", orderDate=" + orderDate + "]";
    }

	public static boolean addOrder(Order order) {
		// TODO Auto-generated method stub
		return false;
	}
}