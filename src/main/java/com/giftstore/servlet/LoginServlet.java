package com.giftstore.servlet;

import com.giftstore.dao.UserDAO;
import com.giftstore.dao.impl.UserDAOImpl;
import com.giftstore.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAOImpl();

    // ── Show Login Page ────────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // If already logged in → redirect to home
        HttpSession session = request.getSession(false);
        if (session != null &&
            session.getAttribute("loggedUser") != null) {
            response.sendRedirect(
                request.getContextPath() + "/home");
            return;
        }

        // Check if coming from registration
        String success = request.getParameter("success");
        if ("registered".equals(success)) {
            request.setAttribute("success",
                "Registration successful! Please login.");
        }

        request.getRequestDispatcher(
            "/jsp/login.jsp").forward(request, response);
    }

    // ── Handle Login Form Submit ───────────────────────────────
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        // Check in database
        User user = userDAO.loginUser(email, password);

        if (user != null) {
            // Login successful → create session
            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", user);
            session.setAttribute("userId",     user.getUserId());
            session.setAttribute("userName",   user.getFullName());
            session.setAttribute("isAdmin",    user.isAdmin());

            // Redirect based on role
            if (user.isAdmin()) {
                response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/home");
            }
        } else {
            // Login failed → show error
            request.setAttribute("error",
                "Invalid email or password! Please try again.");
            request.getRequestDispatcher(
                "/jsp/login.jsp").forward(request, response);
        }
    }
}
