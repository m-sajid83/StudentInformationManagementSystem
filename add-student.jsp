<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head><title>Add Student</title></head>
<body style="font-family: Arial, sans-serif; margin: 40px;">
<h2>Add Student</h2>
<form action="AddStudentServlet" method="post">
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="email" name="email"><br><br>
    Course: <input type="text" name="course"><br><br>
    <input type="submit" value="Add Student">
</form>
<p><a href="index.jsp">Home</a></p>
</body>
</html>
