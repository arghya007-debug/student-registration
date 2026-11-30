<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Registration Confirmation</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
  <h1>Registration Confirmed</h1>
  <p><strong>Registration ID:</strong> <c:out value="${regId}" /></p>
  <p><strong>Student Name:</strong> <c:out value="${fullName}" /></p>
  <p><strong>Department:</strong> <c:out value="${deptName}" /></p>
  <p><strong>Semester:</strong> Semester <c:out value="${semester}" /></p>
  <p><strong>Email:</strong> <c:out value="${email}" /></p>
  <p><strong>Total Fee:</strong> Rs. <c:out value="${totalFee}" /></p>
  <a href="register.jsp">Register Another Student</a>
</div>
</body>
</html>
