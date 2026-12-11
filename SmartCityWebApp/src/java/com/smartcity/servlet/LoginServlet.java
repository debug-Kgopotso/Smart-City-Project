package com.smartcity.servlet;

import ejb.model.User;
import ejb.service.UserService;
import javax.ejb.EJB;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("login.jsp?error=1");
            return;
        }

        if (userService.authenticate(username, password)) {
            User user = userService.findUserByUsername(username);
            userService.updateLastLogin(user.getId());

            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("role", user.getRole());
            session.setAttribute("fullName", user.getFullName());

            String role = user.getRole();
            if ("admin".equals(role)) {
                response.sendRedirect("admin_dashboard.jsp");
            } else if ("worker".equals(role)) {
                response.sendRedirect("worker_dashboard.jsp");
            } else {
                response.sendRedirect("citizen_dashboard.jsp");
            }
        } else {
            response.sendRedirect("login.jsp?error=1");
        }
    }
}