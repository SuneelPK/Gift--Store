package com.giftstore.servlet;

import com.giftstore.dao.UserDAO;
import com.giftstore.dao.impl.UserDAOImpl;
import com.giftstore.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAOImpl();

    // ── Show Register Page ─────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher(
            "/jsp/register.jsp").forward(request, response);
    }

    // ── Handle Register Form Submit ────────────────────────────
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Get form values
        String fullName     = request.getParameter("fullName");
        String email        = request.getParameter("email");
        String password     = request.getParameter("password");
        String phone        = request.getParameter("phone");
        String gender       = request.getParameter("gender");
        String dob          = request.getParameter("dateOfBirth");
        String addressLine1 = request.getParameter("addressLine1");
        String addressLine2 = request.getParameter("addressLine2");
        String city         = request.getParameter("city");
        String state        = request.getParameter("state");
        String pincode      = request.getParameter("pincode");

        // Check if email already exists
        if (userDAO.emailExists(email)) {
            request.setAttribute("error",
                "Email already registered! Please login.");
            request.getRequestDispatcher(
                "/jsp/register.jsp").forward(request, response);
            return;
        }

        // Create user object
        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);
        user.setGender(gender);
        user.setDateOfBirth(Date.valueOf(dob));
        user.setAddressLine1(addressLine1);
        user.setAddressLine2(addressLine2);
        user.setCity(city);
        user.setState(state);
        user.setPincode(pincode);
        user.setCountry("India");

        // Save to database
        boolean success = userDAO.registerUser(user);

        if (success) {
            // Registration successful → go to login
            response.sendRedirect(
                request.getContextPath() +
                "/login?success=registered");
        } else {
            // Registration failed → show error
            request.setAttribute("error",
                "Registration failed! Please try again.");
            request.getRequestDispatcher(
                "/jsp/register.jsp").forward(request, response);
        }
    }
}