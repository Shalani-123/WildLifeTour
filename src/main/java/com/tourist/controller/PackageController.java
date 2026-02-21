package com.tourist.controller;

import com.tourist.dao.PackageDAO;
import com.tourist.model.Package;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/PackageController")
public class PackageController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private PackageDAO dao;

    public void init() {
        dao = new PackageDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            int days = Integer.parseInt(request.getParameter("days"));
            double price = Double.parseDouble(request.getParameter("price"));

            Package pkg = new Package(name, description, days, price);

            if (dao.addPackage(pkg)) {
                response.sendRedirect("packages/viewPackages.jsp");
            } else {
                request.setAttribute("errorMessage", "Failed to add package!");
                RequestDispatcher rd = request.getRequestDispatcher("packages/viewPackages.jsp");
                rd.forward(request, response);
            }
        }
    }
}
