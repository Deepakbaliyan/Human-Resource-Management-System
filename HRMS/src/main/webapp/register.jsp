<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>HRMS - Register</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container" style="max-width:600px; margin:40px auto;">
        <div class="card">
            <h2>Employee Registration</h2>
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error"><%= request.getAttribute("error") %></div>
            <% } %>
            <form action="employee/register" method="post">
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label>Employee ID</label>
                            <input type="text" name="empId" required>
                        </div>
                    </div>
                    <div class="col">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="name" required>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" required>
                        </div>
                    </div>
                    <div class="col">
                        <div class="form-group">
                            <label>Password</label>
                            <input type="password" name="password" required>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label>Phone</label>
                            <input type="text" name="phone">
                        </div>
                    </div>
                    <div class="col">
                        <div class="form-group">
                            <label>Department</label>
                            <select name="department">
                                <option value="">Select Department</option>
                                <option value="IT">IT</option>
                                <option value="HR">HR</option>
                                <option value="Finance">Finance</option>
                                <option value="Marketing">Marketing</option>
                                <option value="Sales">Sales</option>
                                <option value="Operations">Operations</option>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label>Designation</label>
                            <input type="text" name="designation">
                        </div>
                    </div>
                    <div class="col">
                        <div class="form-group">
                            <label>Experience (Years)</label>
                            <input type="number" name="experience" min="0">
                        </div>
                    </div>
                </div>
                <div class="form-group">
                    <label>Education</label>
                    <input type="text" name="education" placeholder="e.g. B.Tech, MCA">
                </div>
                <div class="form-group">
                    <label>Skills</label>
                    <input type="text" name="skills" placeholder="e.g. Java, SQL, Spring">
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <textarea name="address" rows="2"></textarea>
                </div>
                <button type="submit" class="btn btn-primary">Register</button>
                <a href="login.jsp" class="btn btn-warning" style="margin-left:10px;">Back to Login</a>
            </form>
        </div>
    </div>
</body>
</html>
