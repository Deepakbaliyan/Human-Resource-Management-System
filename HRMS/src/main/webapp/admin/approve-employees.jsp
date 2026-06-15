<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee admin = (Employee) session.getAttribute("employee");
    if (admin == null || !admin.getEmpId().equals("ADMIN001")) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Employee> pendingList = dao.getPendingEmployees();
    List<Employee> allList = dao.getAllEmployees();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Approve Employees - HRMS</title>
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
            <h2>Pending Employee Approvals</h2>
            <% if (pendingList.isEmpty()) { %>
                <p style="text-align:center; padding:20px; color:#888;">No pending approvals.</p>
            <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>Emp ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Department</th>
                        <th>Designation</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Employee e : pendingList) { %>
                    <tr>
                        <td><%= e.getEmpId() %></td>
                        <td><%= e.getName() %></td>
                        <td><%= e.getEmail() %></td>
                        <td><%= e.getDepartment() %></td>
                        <td><%= e.getDesignation() %></td>
                        <td>
                            <a href="../admin-action/approve?id=<%= e.getId() %>" class="btn btn-success btn-sm">Approve</a>
                            <a href="../admin-action/reject?id=<%= e.getId() %>" class="btn btn-danger btn-sm">Reject</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } %>
        </div>
        <div class="card">
            <h2>All Employees</h2>
            <table>
                <thead>
                    <tr>
                        <th>Emp ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Department</th>
                        <th>Designation</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Employee e : allList) { %>
                    <tr>
                        <td><%= e.getEmpId() %></td>
                        <td><%= e.getName() %></td>
                        <td><%= e.getEmail() %></td>
                        <td><%= e.getDepartment() %></td>
                        <td><%= e.getDesignation() %></td>
                        <td><span style="color: <%= e.getStatus().equals("approved") ? "green" : "red" %>;"><%= e.getStatus() %></span></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
