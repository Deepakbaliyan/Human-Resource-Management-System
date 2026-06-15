<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List projects = dao.getProjectsByEmployee(emp.getId());
    List leaves = dao.getLeavesByEmployee(emp.getId());
    List salaries = dao.getSalaryByEmployee(emp.getId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard - HRMS</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="header">
        <div class="container">
            <h1>HRMS - Employee Panel</h1>
            <nav>
                <span>Welcome, <%= emp.getName() %></span>
                <a href="dashboard.jsp">Dashboard</a>
                <a href="profile.jsp">Profile</a>
                <a href="salary.jsp">Salary</a>
                <a href="projects.jsp">Projects</a>
                <a href="leave.jsp">Leave</a>
                <a href="report.jsp">Reports</a>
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
            <h2>Welcome, <%= emp.getName() %></h2>
            <p><%= emp.getDesignation() %> | <%= emp.getDepartment() %> | <%= emp.getEmpId() %></p>
        </div>
        <div class="row">
            <div class="col">
                <div class="stat-card">
                    <h3>Total Projects</h3>
                    <div class="number"><%= projects.size() %></div>
                </div>
            </div>
            <div class="col">
                <div class="stat-card">
                    <h3>Leave Applications</h3>
                    <div class="number"><%= leaves.size() %></div>
                </div>
            </div>
            <div class="col">
                <div class="stat-card">
                    <h3>Salary Records</h3>
                    <div class="number"><%= salaries.size() %></div>
                </div>
            </div>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
