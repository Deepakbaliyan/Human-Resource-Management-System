package com.hrms.servlet;

import com.hrms.dao.EmployeeDAO;
import com.hrms.model.Employee;
import com.hrms.model.Leave;
import com.hrms.model.ProjectReport;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/employee/*")
public class EmployeeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Employee emp = (Employee) session.getAttribute("employee");

        if (emp == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String path = request.getPathInfo();

        if (path == null) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        switch (path) {
            case "/register":
                handleRegister(request, response);
                break;
            case "/apply-leave":
                handleApplyLeave(request, response, emp);
                break;
            case "/submit-report":
                handleSubmitReport(request, response, emp);
                break;
            default:
                response.sendRedirect("dashboard.jsp");
        }
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Employee emp = new Employee();
        emp.setEmpId(request.getParameter("empId"));
        emp.setName(request.getParameter("name"));
        emp.setEmail(request.getParameter("email"));
        emp.setPassword(request.getParameter("password"));
        emp.setPhone(request.getParameter("phone"));
        emp.setDepartment(request.getParameter("department"));
        emp.setDesignation(request.getParameter("designation"));
        emp.setAddress(request.getParameter("address"));
        emp.setEducation(request.getParameter("education"));
        emp.setSkills(request.getParameter("skills"));
        emp.setExperience(Integer.parseInt(request.getParameter("experience")));

        boolean success = employeeDAO.register(emp);
        if (success) {
            request.setAttribute("message", "Registration successful! Wait for admin approval.");
            request.getRequestDispatcher("../login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed. Email or Employee ID may already exist.");
            request.getRequestDispatcher("../register.jsp").forward(request, response);
        }
    }

    private void handleApplyLeave(HttpServletRequest request, HttpServletResponse response, Employee emp) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Leave leave = new Leave();
        leave.setEmployeeId(emp.getId());
        leave.setLeaveType(request.getParameter("leaveType"));
        leave.setFromDate(request.getParameter("fromDate"));
        leave.setToDate(request.getParameter("toDate"));
        leave.setReason(request.getParameter("reason"));

        boolean success = employeeDAO.applyLeave(leave);
        if (success) {
            session.setAttribute("message", "Leave application submitted successfully!");
        } else {
            session.setAttribute("error", "Failed to submit leave application.");
        }
        response.sendRedirect("leave.jsp");
    }

    private void handleSubmitReport(HttpServletRequest request, HttpServletResponse response, Employee emp) throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProjectReport report = new ProjectReport();
        report.setEmployeeId(emp.getId());
        report.setProjectId(Integer.parseInt(request.getParameter("projectId")));
        report.setReportTitle(request.getParameter("reportTitle"));
        report.setReportContent(request.getParameter("reportContent"));

        boolean success = employeeDAO.submitReport(report);
        if (success) {
            session.setAttribute("message", "Report submitted successfully!");
        } else {
            session.setAttribute("error", "Failed to submit report.");
        }
        response.sendRedirect("report.jsp");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("../login.jsp");
    }
}
