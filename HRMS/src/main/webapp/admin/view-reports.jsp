<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.ProjectReport" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee admin = (Employee) session.getAttribute("employee");
    if (admin == null || !admin.getEmpId().equals("ADMIN001")) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<ProjectReport> reports = dao.getAllReports();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Project Reports - HRMS</title>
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
        <div class="card">
            <h2>Project Reports from Employees</h2>
            <% if (reports.isEmpty()) { %>
                <p style="text-align:center; padding:40px; color:#888;">No reports submitted yet.</p>
            <% } else { %>
                <% for (ProjectReport r : reports) { %>
                <div style="border:1px solid #e2e8f0; border-radius:5px; padding:20px; margin-bottom:15px;">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;">
                        <h3 style="color:#667eea;"><%= r.getReportTitle() %></h3>
                        <span style="font-size:12px; color:#888;"><%= r.getSubmittedAt() %></span>
                    </div>
                    <p style="font-size:13px; color:#666; margin-bottom:10px;">
                        <strong>Employee:</strong> <%= r.getEmployeeName() %> | 
                        <strong>Project:</strong> <%= r.getProjectName() %>
                    </p>
                    <p><%= r.getReportContent() %></p>
                </div>
                <% } %>
            <% } %>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
