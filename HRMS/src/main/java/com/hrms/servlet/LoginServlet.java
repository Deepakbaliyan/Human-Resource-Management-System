package com.hrms.servlet;

import com.hrms.dao.EmployeeDAO;
import com.hrms.model.Employee;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Employee emp = employeeDAO.login(email, password);

        if (emp != null) {
            HttpSession session = request.getSession();
            session.setAttribute("employee", emp);

            if (emp.getEmpId().equals("ADMIN001")) {
                response.sendRedirect("admin/dashboard.jsp");
            } else {
                if (emp.getStatus().equals("approved")) {
                    response.sendRedirect("employee/dashboard.jsp");
                } else {
                    request.setAttribute("error", "Your account is not approved yet. Please wait for admin approval.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            }
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}
