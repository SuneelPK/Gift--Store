package com.giftstore.servlet;

import com.giftstore.dao.UserDAO;
import com.giftstore.dao.impl.UserDAOImpl;
import com.giftstore.model.User;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute(
            "loggedUser");

        if (user == null || !user.isAdmin()) {
            response.sendRedirect(
                request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        String idParam = request.getParameter("id");

        if ("block".equals(action) && idParam != null) {
            int userId = Integer.parseInt(
                idParam.trim());
            userDAO.deleteUser(userId);
            response.sendRedirect(
                request.getContextPath()
                + "/admin/users?success=blocked");
            return;
        }

        List<User> users = userDAO.getAllUsers();
        String success = request.getParameter("success");
        if (success != null) {
            request.setAttribute("success", success);
        }
        request.setAttribute("users", users);
        request.getRequestDispatcher(
            "/jsp/admin-users.jsp")
            .forward(request, response);
    }
}