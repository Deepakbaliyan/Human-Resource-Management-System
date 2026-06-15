package com.hrms.dao;

import com.hrms.model.Employee;
import com.hrms.model.Leave;
import com.hrms.model.Project;
import com.hrms.model.ProjectReport;
import com.hrms.model.Salary;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

    public boolean register(Employee emp) {
        String sql = "INSERT INTO employee (emp_id, name, email, password, phone, department, designation, address, education, skills, experience) VALUES (?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, emp.getEmpId());
            ps.setString(2, emp.getName());
            ps.setString(3, emp.getEmail());
            ps.setString(4, emp.getPassword());
            ps.setString(5, emp.getPhone());
            ps.setString(6, emp.getDepartment());
            ps.setString(7, emp.getDesignation());
            ps.setString(8, emp.getAddress());
            ps.setString(9, emp.getEducation());
            ps.setString(10, emp.getSkills());
            ps.setInt(11, emp.getExperience());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Employee login(String email, String password) {
        String sql = "SELECT * FROM employee WHERE email=? AND password=?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setEmpId(rs.getString("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setPassword(rs.getString("password"));
                emp.setPhone(rs.getString("phone"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignation(rs.getString("designation"));
                emp.setAddress(rs.getString("address"));
                emp.setEducation(rs.getString("education"));
                emp.setSkills(rs.getString("skills"));
                emp.setExperience(rs.getInt("experience"));
                emp.setStatus(rs.getString("status"));
                return emp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Employee getEmployeeById(int id) {
        String sql = "SELECT * FROM employee WHERE id=?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setEmpId(rs.getString("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setPhone(rs.getString("phone"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignation(rs.getString("designation"));
                emp.setAddress(rs.getString("address"));
                emp.setEducation(rs.getString("education"));
                emp.setSkills(rs.getString("skills"));
                emp.setExperience(rs.getInt("experience"));
                emp.setStatus(rs.getString("status"));
                return emp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Employee> getAllEmployees() {
        List<Employee> list = new ArrayList<>();
        String sql = "SELECT * FROM employee WHERE emp_id != 'ADMIN001'";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setEmpId(rs.getString("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setPhone(rs.getString("phone"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignation(rs.getString("designation"));
                emp.setStatus(rs.getString("status"));
                list.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Employee> getPendingEmployees() {
        List<Employee> list = new ArrayList<>();
        String sql = "SELECT * FROM employee WHERE status='pending'";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setEmpId(rs.getString("emp_id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setPhone(rs.getString("phone"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignation(rs.getString("designation"));
                emp.setStatus(rs.getString("status"));
                list.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean approveEmployee(int id) {
        String sql = "UPDATE employee SET status='approved' WHERE id=?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean rejectEmployee(int id) {
        String sql = "UPDATE employee SET status='rejected' WHERE id=?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean addSalary(Salary salary) {
        String sql = "INSERT INTO salary (employee_id, basic_pay, hra, allowances, deductions, net_salary, salary_month) VALUES (?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, salary.getEmployeeId());
            ps.setDouble(2, salary.getBasicPay());
            ps.setDouble(3, salary.getHra());
            ps.setDouble(4, salary.getAllowances());
            ps.setDouble(5, salary.getDeductions());
            ps.setDouble(6, salary.getNetSalary());
            ps.setString(7, salary.getSalaryMonth());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Salary> getSalaryByEmployee(int employeeId) {
        List<Salary> list = new ArrayList<>();
        String sql = "SELECT s.*, e.name as emp_name FROM salary s JOIN employee e ON s.employee_id=e.id WHERE s.employee_id=? ORDER BY s.paid_date DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, employeeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Salary s = new Salary();
                s.setId(rs.getInt("id"));
                s.setEmployeeId(rs.getInt("employee_id"));
                s.setBasicPay(rs.getDouble("basic_pay"));
                s.setHra(rs.getDouble("hra"));
                s.setAllowances(rs.getDouble("allowances"));
                s.setDeductions(rs.getDouble("deductions"));
                s.setNetSalary(rs.getDouble("net_salary"));
                s.setSalaryMonth(rs.getString("salary_month"));
                s.setPaidDate(rs.getString("paid_date"));
                s.setEmployeeName(rs.getString("emp_name"));
                list.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Salary> getAllSalaries() {
        List<Salary> list = new ArrayList<>();
        String sql = "SELECT s.*, e.name as emp_name FROM salary s JOIN employee e ON s.employee_id=e.id ORDER BY s.paid_date DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Salary s = new Salary();
                s.setId(rs.getInt("id"));
                s.setEmployeeId(rs.getInt("employee_id"));
                s.setBasicPay(rs.getDouble("basic_pay"));
                s.setHra(rs.getDouble("hra"));
                s.setAllowances(rs.getDouble("allowances"));
                s.setDeductions(rs.getDouble("deductions"));
                s.setNetSalary(rs.getDouble("net_salary"));
                s.setSalaryMonth(rs.getString("salary_month"));
                s.setPaidDate(rs.getString("paid_date"));
                s.setEmployeeName(rs.getString("emp_name"));
                list.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean addProject(Project project) {
        String sql = "INSERT INTO project (project_name, description, assigned_to, start_date, end_date, status) VALUES (?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, project.getProjectName());
            ps.setString(2, project.getDescription());
            ps.setInt(3, project.getAssignedTo());
            ps.setString(4, project.getStartDate());
            ps.setString(5, project.getEndDate());
            ps.setString(6, project.getStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Project> getProjectsByEmployee(int employeeId) {
        List<Project> list = new ArrayList<>();
        String sql = "SELECT p.*, e.name as emp_name FROM project p LEFT JOIN employee e ON p.assigned_to=e.id WHERE p.assigned_to=? ORDER BY p.start_date DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, employeeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Project p = new Project();
                p.setId(rs.getInt("id"));
                p.setProjectName(rs.getString("project_name"));
                p.setDescription(rs.getString("description"));
                p.setAssignedTo(rs.getInt("assigned_to"));
                p.setStartDate(rs.getString("start_date"));
                p.setEndDate(rs.getString("end_date"));
                p.setStatus(rs.getString("status"));
                p.setAssignedEmployeeName(rs.getString("emp_name"));
                list.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Project> getAllProjects() {
        List<Project> list = new ArrayList<>();
        String sql = "SELECT p.*, e.name as emp_name FROM project p LEFT JOIN employee e ON p.assigned_to=e.id ORDER BY p.start_date DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Project p = new Project();
                p.setId(rs.getInt("id"));
                p.setProjectName(rs.getString("project_name"));
                p.setDescription(rs.getString("description"));
                p.setAssignedTo(rs.getInt("assigned_to"));
                p.setStartDate(rs.getString("start_date"));
                p.setEndDate(rs.getString("end_date"));
                p.setStatus(rs.getString("status"));
                p.setAssignedEmployeeName(rs.getString("emp_name"));
                list.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean applyLeave(Leave leave) {
        String sql = "INSERT INTO leave_request (employee_id, leave_type, from_date, to_date, reason) VALUES (?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, leave.getEmployeeId());
            ps.setString(2, leave.getLeaveType());
            ps.setString(3, leave.getFromDate());
            ps.setString(4, leave.getToDate());
            ps.setString(5, leave.getReason());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Leave> getLeavesByEmployee(int employeeId) {
        List<Leave> list = new ArrayList<>();
        String sql = "SELECT * FROM leave_request WHERE employee_id=? ORDER BY applied_at DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, employeeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Leave l = new Leave();
                l.setId(rs.getInt("id"));
                l.setEmployeeId(rs.getInt("employee_id"));
                l.setLeaveType(rs.getString("leave_type"));
                l.setFromDate(rs.getString("from_date"));
                l.setToDate(rs.getString("to_date"));
                l.setReason(rs.getString("reason"));
                l.setStatus(rs.getString("status"));
                l.setAppliedAt(rs.getString("applied_at"));
                list.add(l);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Leave> getAllLeaves() {
        List<Leave> list = new ArrayList<>();
        String sql = "SELECT l.*, e.name as emp_name FROM leave_request l JOIN employee e ON l.employee_id=e.id ORDER BY l.applied_at DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Leave l = new Leave();
                l.setId(rs.getInt("id"));
                l.setEmployeeId(rs.getInt("employee_id"));
                l.setLeaveType(rs.getString("leave_type"));
                l.setFromDate(rs.getString("from_date"));
                l.setToDate(rs.getString("to_date"));
                l.setReason(rs.getString("reason"));
                l.setStatus(rs.getString("status"));
                l.setAppliedAt(rs.getString("applied_at"));
                l.setEmployeeName(rs.getString("emp_name"));
                list.add(l);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateLeaveStatus(int leaveId, String status) {
        String sql = "UPDATE leave_request SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, leaveId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean submitReport(ProjectReport report) {
        String sql = "INSERT INTO project_report (employee_id, project_id, report_title, report_content) VALUES (?,?,?,?)";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, report.getEmployeeId());
            ps.setInt(2, report.getProjectId());
            ps.setString(3, report.getReportTitle());
            ps.setString(4, report.getReportContent());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<ProjectReport> getReportsByEmployee(int employeeId) {
        List<ProjectReport> list = new ArrayList<>();
        String sql = "SELECT r.*, p.project_name FROM project_report r JOIN project p ON r.project_id=p.id WHERE r.employee_id=? ORDER BY r.submitted_at DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, employeeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ProjectReport r = new ProjectReport();
                r.setId(rs.getInt("id"));
                r.setEmployeeId(rs.getInt("employee_id"));
                r.setProjectId(rs.getInt("project_id"));
                r.setReportTitle(rs.getString("report_title"));
                r.setReportContent(rs.getString("report_content"));
                r.setSubmittedAt(rs.getString("submitted_at"));
                r.setProjectName(rs.getString("project_name"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<ProjectReport> getAllReports() {
        List<ProjectReport> list = new ArrayList<>();
        String sql = "SELECT r.*, e.name as emp_name, p.project_name FROM project_report r JOIN employee e ON r.employee_id=e.id JOIN project p ON r.project_id=p.id ORDER BY r.submitted_at DESC";
        try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ProjectReport r = new ProjectReport();
                r.setId(rs.getInt("id"));
                r.setEmployeeId(rs.getInt("employee_id"));
                r.setProjectId(rs.getInt("project_id"));
                r.setReportTitle(rs.getString("report_title"));
                r.setReportContent(rs.getString("report_content"));
                r.setSubmittedAt(rs.getString("submitted_at"));
                r.setEmployeeName(rs.getString("emp_name"));
                r.setProjectName(rs.getString("project_name"));
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
