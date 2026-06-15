<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Salary" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee admin = (Employee) session.getAttribute("employee");
    if (admin == null || !admin.getEmpId().equals("ADMIN001")) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Employee> empList = dao.getAllEmployees();
    List<Salary> salaryList = dao.getAllSalaries();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Salary - HRMS</title>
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
        <% if (session.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= session.getAttribute("error") %></div>
            <% session.removeAttribute("error"); %>
        <% } %>
        <div class="row">
            <div class="col">
                <div class="card">
                    <h2>Add Salary</h2>
                    <form action="../admin-action/add-salary" method="post">
                        <div class="form-group">
                            <label>Employee</label>
                            <select name="employeeId" required>
                                <option value="">Select Employee</option>
                                <% for (Employee e : empList) { %>
                                    <option value="<%= e.getId() %>"><%= e.getName() %> (<%= e.getEmpId() %>)</option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Salary Month</label>
                            <input type="month" name="salaryMonth" required>
                        </div>
                        <div class="row">
                            <div class="col">
                                <div class="form-group">
                                    <label>Basic Pay</label>
                                    <input type="number" step="0.01" name="basicPay" required>
                                </div>
                            </div>
                            <div class="col">
                                <div class="form-group">
                                    <label>HRA</label>
                                    <input type="number" step="0.01" name="hra" required>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col">
                                <div class="form-group">
                                    <label>Allowances</label>
                                    <input type="number" step="0.01" name="allowances" required>
                                </div>
                            </div>
                            <div class="col">
                                <div class="form-group">
                                    <label>Deductions</label>
                                    <input type="number" step="0.01" name="deductions" required>
                                </div>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-primary">Add Salary</button>
                    </form>
                </div>
            </div>
            <div class="col">
                <div class="card">
                    <h2>Salary Records</h2>
                    <% if (salaryList.isEmpty()) { %>
                        <p style="text-align:center; padding:20px; color:#888;">No salary records.</p>
                    <% } else { %>
                    <table>
                        <thead>
                            <tr>
                                <th>Employee</th>
                                <th>Month</th>
                                <th>Net Salary</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Salary s : salaryList) { %>
                            <tr>
                                <td><%= s.getEmployeeName() %></td>
                                <td><%= s.getSalaryMonth() %></td>
                                <td>&#8377; <%= String.format("%.2f", s.getNetSalary()) %></td>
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
