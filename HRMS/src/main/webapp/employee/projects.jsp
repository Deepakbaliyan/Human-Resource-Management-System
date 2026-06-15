<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Project" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Project> projects = dao.getProjectsByEmployee(emp.getId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Projects - HRMS</title>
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
            <h2>My Projects</h2>
            <% if (projects.isEmpty()) { %>
                <p style="text-align:center; padding:40px; color:#888;">No projects assigned yet.</p>
            <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>Project Name</th>
                            <th>Description</th>
                            <th>Start Date</th>
                            <th>End Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Project p : projects) { %>
                        <tr>
                            <td><strong><%= p.getProjectName() %></strong></td>
                            <td><%= p.getDescription() != null ? p.getDescription() : "N/A" %></td>
                            <td><%= p.getStartDate() != null ? p.getStartDate() : "N/A" %></td>
                            <td><%= p.getEndDate() != null ? p.getEndDate() : "N/A" %></td>
                            <td><span style="color: <%= p.getStatus().equals("active") ? "green" : "red" %>;"><%= p.getStatus() %></span></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
