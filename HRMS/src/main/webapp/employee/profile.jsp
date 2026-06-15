<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    Employee empDetail = dao.getEmployeeById(emp.getId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile - HRMS</title>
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
        <div class="card">
            <h2>My Profile</h2>
            <table>
                <tr><th style="width:200px;">Employee ID</th><td><%= empDetail.getEmpId() %></td></tr>
                <tr><th>Name</th><td><%= empDetail.getName() %></td></tr>
                <tr><th>Email</th><td><%= empDetail.getEmail() %></td></tr>
                <tr><th>Phone</th><td><%= empDetail.getPhone() != null ? empDetail.getPhone() : "N/A" %></td></tr>
                <tr><th>Department</th><td><%= empDetail.getDepartment() != null ? empDetail.getDepartment() : "N/A" %></td></tr>
                <tr><th>Designation</th><td><%= empDetail.getDesignation() != null ? empDetail.getDesignation() : "N/A" %></td></tr>
                <tr><th>Education</th><td><%= empDetail.getEducation() != null ? empDetail.getEducation() : "N/A" %></td></tr>
                <tr><th>Skills</th><td><%= empDetail.getSkills() != null ? empDetail.getSkills() : "N/A" %></td></tr>
                <tr><th>Experience</th><td><%= empDetail.getExperience() %> years</td></tr>
                <tr><th>Address</th><td><%= empDetail.getAddress() != null ? empDetail.getAddress() : "N/A" %></td></tr>
                <tr><th>Status</th><td><span style="color: green; font-weight: bold;"><%= empDetail.getStatus() %></span></td></tr>
            </table>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
