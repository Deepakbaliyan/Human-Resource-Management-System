<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Leave" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee admin = (Employee) session.getAttribute("employee");
    if (admin == null || !admin.getEmpId().equals("ADMIN001")) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Leave> leaves = dao.getAllLeaves();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Leave Requests - HRMS</title>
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
            <h2>Leave Requests</h2>
            <% if (leaves.isEmpty()) { %>
                <p style="text-align:center; padding:40px; color:#888;">No leave requests found.</p>
            <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>Employee</th>
                        <th>Leave Type</th>
                        <th>From</th>
                        <th>To</th>
                        <th>Reason</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Leave l : leaves) { %>
                    <tr>
                        <td><%= l.getEmployeeName() %></td>
                        <td><%= l.getLeaveType() %></td>
                        <td><%= l.getFromDate() %></td>
                        <td><%= l.getToDate() %></td>
                        <td><%= l.getReason() != null ? l.getReason() : "" %></td>
                        <td>
                            <% if (l.getStatus().equals("approved")) { %>
                                <span style="color:green;font-weight:bold;">Approved</span>
                            <% } else if (l.getStatus().equals("rejected")) { %>
                                <span style="color:red;font-weight:bold;">Rejected</span>
                            <% } else { %>
                                <span style="color:orange;font-weight:bold;">Pending</span>
                            <% } %>
                        </td>
                        <td>
                            <% if (l.getStatus().equals("pending")) { %>
                                <a href="../admin-action/approve-leave?id=<%= l.getId() %>" class="btn btn-success btn-sm">Approve</a>
                                <a href="../admin-action/reject-leave?id=<%= l.getId() %>" class="btn btn-danger btn-sm">Reject</a>
                            <% } else { %>
                                <span style="color:#888;">-</span>
                            <% } %>
                        </td>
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
