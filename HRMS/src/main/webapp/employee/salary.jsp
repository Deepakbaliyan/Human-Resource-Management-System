<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Salary" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Salary> salaries = dao.getSalaryByEmployee(emp.getId());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Salary - HRMS</title>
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
            <h2>Salary Details</h2>
            <% if (salaries.isEmpty()) { %>
                <p style="text-align:center; padding:40px; color:#888;">No salary records found.</p>
            <% } else { %>
                <table>
                    <thead>
                        <tr>
                            <th>Month</th>
                            <th>Basic Pay</th>
                            <th>HRA</th>
                            <th>Allowances</th>
                            <th>Deductions</th>
                            <th>Net Salary</th>
                            <th>Paid Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Salary s : salaries) { %>
                        <tr>
                            <td><%= s.getSalaryMonth() %></td>
                            <td>&#8377; <%= String.format("%.2f", s.getBasicPay()) %></td>
                            <td>&#8377; <%= String.format("%.2f", s.getHra()) %></td>
                            <td>&#8377; <%= String.format("%.2f", s.getAllowances()) %></td>
                            <td>&#8377; <%= String.format("%.2f", s.getDeductions()) %></td>
                            <td><strong>&#8377; <%= String.format("%.2f", s.getNetSalary()) %></strong></td>
                            <td><%= s.getPaidDate() %></td>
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
