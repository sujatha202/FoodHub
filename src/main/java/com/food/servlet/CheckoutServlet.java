package com.food.servlet;

import java.io.IOException;
import java.sql.Timestamp;


import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderDAOImpl orderDAO;

    @Override
    public void init() throws ServletException {
        orderDAO = new OrderDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Check whether the user is logged in
        User user = (User) session.getAttribute("user");
        System.out.println(user);

        if (user == null) {
            response.sendRedirect("login.html");
            return;
        }
        // Get the cart
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        // Get form data
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String paymentMode = request.getParameter("paymentMode");

        // Calculate total amount
        double totalAmount = 0;
        int restaurantId = 0;

        for (CartItem item : cart.getItems().values()) {

            totalAmount += item.getPrice() * item.getQty();

            // Store restaurant id
            restaurantId = item.getRestaurantId();
        }

        // Create order object
        Order order  = new Order();

        order.setUserId(user.getUserId());
        order.setRestaurantId(restaurantId);
        order.setDeliveryAddress(address);
        order.setPhoneNumber(phone);
        order.setPaymentMode(paymentMode);
        order.setTotalAmount(totalAmount);
        order.setStatus("Pending");
        order.setOrderDate(new Timestamp(System.currentTimeMillis()));

        // Save order
        boolean success = orderDAO.addOrder(order);

       

        System.out.println("Order Saved = " + success);

        if (success) {

            // Store order details for orderSuccess.jsp
            session.setAttribute("customerName", user.getUserId());
            session.setAttribute("paymentMode", paymentMode);
            session.setAttribute("grandTotal", totalAmount);

            // IMPORTANT:
            // Use the actual generated order ID from your Order object
            session.setAttribute("orderId", String.valueOf(order.getOrderId()));

            // Clear cart after successful order
            session.removeAttribute("cart");

            // Redirect to success page
            response.sendRedirect(request.getContextPath() + "/orderSuccess.jsp");

        } else {

            request.setAttribute("error", "Failed to place order.");
            request.getRequestDispatcher("checkout.jsp")
                   .forward(request, response);
        }

    }
}