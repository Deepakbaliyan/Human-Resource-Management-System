<%@ page import="com.hrms.model.Employee" %>
<%@ page import="com.hrms.model.Project" %>
<%@ page import="com.hrms.model.ProjectReport" %>
<%@ page import="com.hrms.dao.EmployeeDAO" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Employee emp = (Employee) session.getAttribute("employee");
    if (emp == null) { response.sendRedirect("../login.jsp"); return; }
    EmployeeDAO dao = new EmployeeDAO();
    List<Project> projects = dao.getProjectsByEmployee(emp.getId());
    List<ProjectReport> reports = dao.getReportsByEmployee(emp.getId());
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
                    <h2>Submit Project Report</h2>
                    <form action="../employee/submit-report" method="post">
                        <div class="form-group">
                            <label>Select Project</label>
                            <select name="projectId" required>
                                <option value="">Select Project</option>
                                <% for (Project p : projects) { %>
                                    <option value="<%= p.getId() %>"><%= p.getProjectName() %></option>
                                <% } %>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Report Title</label>
                            <input type="text" name="reportTitle" required>
                        </div>
                        <div class="form-group">
                            <label>Report Content</label>
                            <textarea name="reportContent" rows="6" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary">Submit Report</button>
                    </form>
                </div>
            </div>
            <div class="col">
                <div class="card">
                    <h2>My Reports</h2>
                    <% if (reports.isEmpty()) { %>
                        <p style="text-align:center; padding:20px; color:#888;">No reports submitted yet.</p>
                    <% } else { %>
                        <% for (ProjectReport r : reports) { %>
                        <div style="border:1px solid #e2e8f0; border-radius:5px; padding:15px; margin-bottom:15px;">
                            <h3 style="color:#667eea;"><%= r.getReportTitle() %></h3>
                            <p style="font-size:12px; color:#888;">Project: <%= r.getProjectName() %> | Submitted: <%= r.getSubmittedAt() %></p>
                            <p style="margin-top:10px;"><%= r.getReportContent() %></p>
                        </div>
                        <% } %>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    <div class="footer"><p>&copy; 2026 HRMS - Human Resource Management System</p></div>
</body>
</html>
