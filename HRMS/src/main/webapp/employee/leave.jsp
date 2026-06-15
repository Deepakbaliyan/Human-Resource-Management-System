<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Leave" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Leave> leaves = dao.getLeavesByEmployee(emp.getId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Leave Management - HRMS</title>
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
        <% if (session.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= session.getAttribute("error") %></div>
            <% session.removeAttribute("error"); %>
        <% } %>
        <div class="row">
            <div class="col">
                <div class="card">
                    <h2>Apply for Leave</h2>
                    <form action="../employee/apply-leave" method="post">
                        <div class="form-group">
                            <label>Leave Type</label>
                            <select name="leaveType" required>
                                <option value="">Select Type</option>
                                <option value="Sick Leave">Sick Leave</option>
                                <option value="Casual Leave">Casual Leave</option>
                                <option value="Annual Leave">Annual Leave</option>
                                <option value="Personal Leave">Personal Leave</option>
                            </select>
                        </div>
                        <div class="row">
                            <div class="col">
                                <div class="form-group">
                                    <label>From Date</label>
                                    <input type="date" name="fromDate" required>
                                </div>
                            </div>
                            <div class="col">
                                <div class="form-group">
                                    <label>To Date</label>
                                    <input type="date" name="toDate" required>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Reason</label>
                            <textarea name="reason" rows="3" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">Apply</button>
                    </form>
                </div>
            </div>
            <div class="col">
                <div class="card">
                    <h2>Leave History</h2>
                    <% if (leaves.isEmpty()) { %>
                        <p style="text-align:center; padding:20px; color:#888;">No leave records found.</p>
                    <% } else { %>
                        <table>
                            <thead>
                                <tr>
                                    <th>Type</th>
                                    <th>From</th>
                                    <th>To</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Leave l : leaves) { %>
                                <tr>
                                    <td><%= l.getLeaveType() %></td>
                                    <td><%= l.getFromDate() %></td>
                                    <td><%= l.getToDate() %></td>
                                    <td>
                                        <% if (l.getStatus().equals("approved")) { %>
                                            <span style="color:green;font-weight:bold;">Approved</span>
                                        <% } else if (l.getStatus().equals("rejected")) { %>
                                            <span style="color:red;font-weight:bold;">Rejected</span>
                                        <% } else { %>
                                            <span style="color:orange;font-weight:bold;">Pending</span>
                                        <% } %>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
