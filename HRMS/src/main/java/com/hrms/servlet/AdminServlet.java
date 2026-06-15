package com.hrms.servlet;

import com.hrms.dao.EmployeeDAO;
import com.hrms.model.Employee;
import com.hrms.model.Project;
import com.hrms.model.Salary;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin-action/*")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO = new EmployeeDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Employee admin = (Employee) session.getAttribute("employee");

        if (admin == null || !admin.getEmpId().equals("ADMIN001")) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String path = request.getPathInfo();

        if (path == null) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        switch (path) {
            case "/approve":
                handleApprove(request, response);
                break;
            case "/reject":
                handleReject(request, response);
                break;
            case "/add-salary":
                handleAddSalary(request, response);
                break;
            case "/add-project":
                handleAddProject(request, response);
                break;
            case "/approve-leave":
                handleApproveLeave(request, response);
                break;
            case "/reject-leave":
                handleRejectLeave(request, response);
                break;
            default:
                response.sendRedirect("dashboard.jsp");
        }
    }

    private void handleApprove(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        employeeDAO.approveEmployee(id);
        response.sendRedirect("approve-employees.jsp");
    }

    private void handleReject(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        employeeDAO.rejectEmployee(id);
        response.sendRedirect("approve-employees.jsp");
    }

    private void handleAddSalary(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Salary salary = new Salary();
        salary.setEmployeeId(Integer.parseInt(request.getParameter("employeeId")));
        salary.setBasicPay(Double.parseDouble(request.getParameter("basicPay")));
        salary.setHra(Double.parseDouble(request.getParameter("hra")));
        salary.setAllowances(Double.parseDouble(request.getParameter("allowances")));
        salary.setDeductions(Double.parseDouble(request.getParameter("deductions")));

        double netSalary = salary.getBasicPay() + salary.getHra() + salary.getAllowances() - salary.getDeductions();
        salary.setNetSalary(netSalary);
        salary.setSalaryMonth(request.getParameter("salaryMonth"));

        boolean success = employeeDAO.addSalary(salary);
        HttpSession session = request.getSession();
        if (success) {
            session.setAttribute("message", "Salary added successfully!");
        } else {
            session.setAttribute("error", "Failed to add salary.");
        }
        response.sendRedirect("add-salary.jsp");
    }

    private void handleAddProject(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Project project = new Project();
        project.setProjectName(request.getParameter("projectName"));
        project.setDescription(request.getParameter("description"));
        int assignedTo = Integer.parseInt(request.getParameter("assignedTo"));
        if (assignedTo > 0) {
            project.setAssignedTo(assignedTo);
        }
        project.setStartDate(request.getParameter("startDate"));
        project.setEndDate(request.getParameter("endDate"));
        project.setStatus(request.getParameter("status"));

        boolean success = employeeDAO.addProject(project);
        HttpSession session = request.getSession();
        if (success) {
            session.setAttribute("message", "Project added successfully!");
        } else {
            session.setAttribute("error", "Failed to add project.");
        }
        response.sendRedirect("add-project.jsp");
    }

    private void handleApproveLeave(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        employeeDAO.updateLeaveStatus(id, "approved");
        response.sendRedirect("leave-requests.jsp");
    }

    private void handleRejectLeave(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        employeeDAO.updateLeaveStatus(id, "rejected");
        response.sendRedirect("leave-requests.jsp");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("dashboard.jsp");
    }
}
