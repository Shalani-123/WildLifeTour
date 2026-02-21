package com.tourist.controller;

import com.tourist.dao.UserDAO;
import com.tourist.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/register") 
public class UserRegisterServlet extends HttpServlet {
    @Override 
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	response.setContentType("text/html");
    	PrintWriter out=response.getWriter();
        String name     = request.getParameter("name");
        String email    = request.getParameter("email");
        String phone    = request.getParameter("phone");
        String password = request.getParameter("password");

        User user = new User(name, email, phone, password);
        UserDAO dao = new UserDAO();

        if (dao.register(user)) {
            response.sendRedirect("Login.jsp?msg=registered");
        } else {
            response.sendRedirect("register.jsp?error=1");
        }
    }
}
