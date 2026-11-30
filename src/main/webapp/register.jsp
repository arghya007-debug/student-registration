<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Student Registration System</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
  <h1>Student Registration Form</h1>
  <% if (request.getAttribute("error") != null) { %>
    <p class="error"><%= request.getAttribute("error") %></p>
  <% } %>
  <form id="regForm" action="register" method="post">
    <label>Full Name
      <input type="text" name="fullName" maxlength="100" required></label>

    <label>Gender
      <select name="gender" required>
        <option value="">-- Select Gender --</option>
        <option value="Male">Male</option>
        <option value="Female">Female</option>
        <option value="Other">Other</option>
      </select></label>

    <label>Date of Birth
      <input type="date" name="dob" id="dob" required></label>

    <label>Email Address
      <input type="email" name="email" id="email" required></label>

    <label>Phone Number
      <input type="text" name="phone" id="phone" pattern="[0-9]{10}" required></label>

    <label>Qualifying Exam Percentage (%)
      <input type="number" name="prevPercentage" id="prevPercentage" step="0.01" min="0" max="100" required></label>

    <label>Department / Program
      <select name="departmentId" required>
        <option value="">-- Select Department --</option>
        <option value="1">B.Tech Information Technology (IT)</option>
        <option value="2">B.Tech Computer Science &amp; Engineering (CSE)</option>
        <option value="3">B.Tech Electronics &amp; Communication (ECE)</option>
      </select></label>

    <label>Semester
      <select name="semester" required>
        <option value="">-- Select Semester --</option>
        <option value="1">Semester I</option>
        <option value="3">Semester III</option>
        <option value="5">Semester V</option>
        <option value="7">Semester VII</option>
      </select></label>

    <label>Permanent Address
      <textarea name="address" rows="3" required></textarea></label>

    <button type="submit">Submit Registration</button>
  </form>
</div>
<script src="validate.js"></script>
</body>
</html>
