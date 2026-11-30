package com.college.servlet;

import com.college.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDate;
import java.time.Period;
import java.util.Random;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fullName = val(req, "fullName");
        String gender   = val(req, "gender");
        String email    = val(req, "email");
        String phone    = val(req, "phone");
        String address  = val(req, "address");
        LocalDate dob   = null;
        double percentage = 0.0;
        int deptId = 0, semester = 0;
        String error = null;

        try {
            dob        = LocalDate.parse(val(req, "dob"));
            percentage = Double.parseDouble(val(req, "prevPercentage"));
            deptId     = Integer.parseInt(val(req, "departmentId"));
            semester   = Integer.parseInt(val(req, "semester"));
        } catch (Exception e) {
            error = "Please fill in all fields with valid values.";
        }

        if (error == null && (fullName.isEmpty() || gender.isEmpty() || address.isEmpty()
                || !email.matches("^[\\w.+-]+@[\\w-]+\\.[\\w.]+$")
                || !phone.matches("\\d{10}"))) {
            error = "Enter a valid name, email, address, and 10-digit phone number.";
        } else if (error == null && Period.between(dob, LocalDate.now()).getYears() < 17) {
            error = "Applicant must be at least 17 years old to register.";
        } else if (error == null && (percentage < 45.0 || percentage > 100.0)) {
            error = "Qualifying percentage must be between 45% and 100%.";
        } else if (error == null && (semester < 1 || semester > 8)) {
            error = "Please select a valid semester.";
        }

        if (error != null) {
            showError(req, resp, error);
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            PreparedStatement ps = con.prepareStatement(
                "SELECT dept_code, dept_name, semester_fee, total_seats "
              + "FROM departments WHERE id = ? FOR UPDATE");
            ps.setInt(1, deptId);
            ResultSet rs = ps.executeQuery();
            if (!rs.next()) {
                con.rollback();
                showError(req, resp, "Selected department does not exist.");
                return;
            }
            String deptCode    = rs.getString("dept_code");
            String deptName    = rs.getString("dept_name");
            BigDecimal fee     = rs.getBigDecimal("semester_fee");
            int totalSeats     = rs.getInt("total_seats");

            ps = con.prepareStatement("SELECT COUNT(*) FROM students WHERE email = ?");
            ps.setString(1, email);
            rs = ps.executeQuery();
            rs.next();
            if (rs.getInt(1) > 0) {
                con.rollback();
                showError(req, resp, "A student with this email is already registered.");
                return;
            }

            ps = con.prepareStatement(
                "SELECT COUNT(*) FROM students "
              + "WHERE department_id = ? AND reg_status = 'REGISTERED'");
            ps.setInt(1, deptId);
            rs = ps.executeQuery();
            rs.next();
            if (totalSeats - rs.getInt(1) <= 0) {
                con.rollback();
                showError(req, resp, "No seats available in " + deptName + ".");
                return;
            }

            String regId = "REG-" + deptCode + "-" + LocalDate.now().getYear()
                         + "-" + (1000 + new Random().nextInt(9000));

            ps = con.prepareStatement(
                "INSERT INTO students (registration_id, full_name, gender, dob, "
              + "email, phone, address, prev_percentage, semester, department_id, "
              + "total_fee, reg_status) VALUES (?,?,?,?,?,?,?,?,?,?,?,'REGISTERED')");
            ps.setString(1, regId);
            ps.setString(2, fullName);
            ps.setString(3, gender);
            ps.setDate(4, Date.valueOf(dob));
            ps.setString(5, email);
            ps.setString(6, phone);
            ps.setString(7, address);
            ps.setBigDecimal(8, BigDecimal.valueOf(percentage));
            ps.setInt(9, semester);
            ps.setInt(10, deptId);
            ps.setBigDecimal(11, fee);
            ps.executeUpdate();
            con.commit();

            req.setAttribute("regId", regId);
            req.setAttribute("fullName", fullName);
            req.setAttribute("deptName", deptName);
            req.setAttribute("semester", semester);
            req.setAttribute("email", email);
            req.setAttribute("totalFee", fee);
            req.getRequestDispatcher("confirmation.jsp").forward(req, resp);

        } catch (SQLException e) {
            showError(req, resp, "Database error occurred. Please try again.");
        }
    }

    private String val(HttpServletRequest req, String key) {
        String v = req.getParameter(key);
        return v == null ? "" : v.trim();
    }

    private void showError(HttpServletRequest req, HttpServletResponse resp,
            String msg) throws ServletException, IOException {
        req.setAttribute("error", msg);
        req.getRequestDispatcher("register.jsp").forward(req, resp);
    }
}
