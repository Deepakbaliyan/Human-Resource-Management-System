<%@ page import="com.hrms.model.Employee,com.hrms.dao.EmployeeDAO,java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee admin = (Employee) session.getAttribute("employee");
    if (admin == null || !admin.getEmpId().equals("ADMIN001")) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    EmployeeDAO dao = new EmployeeDAO();
    List pendingEmps = dao.getPendingEmployees();
    List allEmps = dao.getAllEmployees();
    List allLeaves = dao.getAllLeaves();
    List allReports = dao.getAllReports();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - HRMS</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>HRMS - Admin Panel</h1>
            <nav>
                <span>Welcome, Admin</span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="approve-employees.jsp">Approve Employees</a>
                <a href="add-salary.jsp">Add Salary</a>
                <a href="add-project.jsp">Add Project</a>
                <a href="leave-requests.jsp">Leave Requests</a>
                <a href="view-reports.jsp">View Reports</a>
                <a href="../logout">Logout</a>
            </nav>
        </div>
    </div>
    <div class="container">
        <% if (session.getAttribute("message") != null) { %>
            <div class="alert alert-success"><%= session.getAttribute("message") %></div>
            <% session.removeAttribute("message"); %>
        <% } %>
        <div class="welcome-section">
            <h2>Admin Dashboard</h2>
            <p>Manage employees, projects, salaries, and leave requests</p>
        </div>
        <div class="row">
            <div class="col">
                <div class="stat-card">
                    <h3>Total Employees</h3>
                    <div class="number"><%= allEmps.size() %></div>
                </div>
            </div>
            <div class="col">
                <div class="stat-card">
                    <h3>Pending Approvals</h3>
                    <div class="number"><%= pendingEmps.size() %></div>
                </div>
            </div>
            <div class="col">
                <div class="stat-card">
                    <h3>Leave Requests</h3>
                    <div class="number"><%= allLeaves.size() %></div>
                </div>
            </div>
            <div class="col">
                <div class="stat-card">
                    <h3>Project Reports</h3>
                    <div class="number"><%= allReports.size() %></div>
                </div>
            </div>
        </div>
        <div class="nav-links">
            <a href="approve-employees.jsp">&#128100; Approve Employees</a>
            <a href="add-salary.jsp">&#128176; Add Salary</a>
            <a href="add-project.jsp">&#128187; Add Project</a>
            <a href="leave-requests.jsp">&#128197; Leave Requests</a>
            <a href="view-reports.jsp">&#128196; View Reports</a>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
