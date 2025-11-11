<%@ page import="com.myproject.sims.model.Student" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head><title>Update Student</title></head>
<body style="font-family: Arial, sans-serif; margin: 40px;">
<h2>Update Student</h2>
<%
    Student s = (Student) request.getAttribute("student"); 
    if (s == null) { out.println("<p>Student not found.</p>"); } else {
%>
<form action="EditStudentServlet" method="post">
    <input type="hidden" name="id" value="<%= s.getId() %>">
    Name: <input type="text" name="name" value="<%= s.getName() %>" required><br><br>
    Email: <input type="email" name="email" value="<%= s.getEmail() %>"><br><br>
    Course: <input type="text" name="course" value="<%= s.getCourse() %>"><br><br>
    <input type="submit" value="Update Student">
</form>
<% } %>
<p><a href="ViewStudentsServlet">Back to list</a></p>
</body>
</html>
