package com.smartcity.servlet;

import ejb.model.User;
import ejb.service.UserService;
import javax.ejb.EJB;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");

        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            fullName == null || fullName.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {
            response.sendRedirect("register.jsp?error=Please fill in all required fields");
            return;
        }

        User existingUser = userService.findUserByUsername(username);
        if (existingUser != null) {
            response.sendRedirect("register.jsp?error=Username already exists");
            return;
        }

        User user = new User(username, password, fullName, email, phone, role);
        userService.createUser(user);

        response.sendRedirect("login.jsp?registered=1");
    }
}