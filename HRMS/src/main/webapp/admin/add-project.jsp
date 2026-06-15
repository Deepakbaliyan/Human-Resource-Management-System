<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Project" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee admin = (Employee) session.getAttribute("employee");
    if (admin == null || !admin.getEmpId().equals("ADMIN001")) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Employee> empList = dao.getAllEmployees();
    List<Project> projectList = dao.getAllProjects();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Project - HRMS</title>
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
                    <h2>Add Project</h2>
                    <form action="../admin-action/add-project" method="post">
                        <div class="form-group">
                            <label>Project Name</label>
                            <input type="text" name="projectName" required>
                        </div>
                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description" rows="3"></textarea>
                        </div>
                        <div class="form-group">
                            <label>Assign to Employee</label>
                            <select name="assignedTo">
                                <option value="0">Not Assigned</option>
                                <% for (Employee e : empList) { %>
                                    <option value="<%= e.getId() %>"><%= e.getName() %> (<%= e.getEmpId() %>)</option>
                                <% } %>
                            </select>
                        </div>
                        <div class="row">
                            <div class="col">
                                <div class="form-group">
                                    <label>Start Date</label>
                                    <input type="date" name="startDate">
                                </div>
                            </div>
                            <div class="col">
                                <div class="form-group">
                                    <label>End Date</label>
                                    <input type="date" name="endDate">
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="active">Active</option>
                                <option value="completed">Completed</option>
                                <option value="on-hold">On Hold</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary">Add Project</button>
                    </form>
                </div>
            </div>
            <div class="col">
                <div class="card">
                    <h2>All Projects</h2>
                    <% if (projectList.isEmpty()) { %>
                        <p style="text-align:center; padding:20px; color:#888;">No projects added yet.</p>
                    <% } else { %>
                    <table>
                        <thead>
                            <tr>
                                <th>Project Name</th>
                                <th>Assigned To</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Project p : projectList) { %>
                            <tr>
                                <td><%= p.getProjectName() %></td>
                                <td><%= p.getAssignedEmployeeName() != null ? p.getAssignedEmployeeName() : "Unassigned" %></td>
                                <td><span style="color: <%= p.getStatus().equals("active") ? "green" : "orange" %>;"><%= p.getStatus() %></span></td>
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
