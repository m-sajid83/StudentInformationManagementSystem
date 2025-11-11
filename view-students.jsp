<%@ page import="java.util.*,com.myproject.sims.model.Student" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head><title>View Students</title></head>
<body style="font-family: Arial, sans-serif; margin: 40px;">
<h2>Students</h2>
<p><a href="index.jsp">Home</a> | <a href="add-student.jsp">Add New</a></p>
<%
    List<Student> students = (List<Student>) request.getAttribute("students"); 
    if (students == null) { out.println("<p>No students found.</p>"); }
    else {
%>
<table border="1" cellpadding="8" cellspacing="0">
    <tr><th>ID</th><th>Name</th><th>Email</th><th>Course</th><th>Actions</th></tr>
    <%
        for (Student s : students) {
    %>
    <tr>
        <td><%= s.getId() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getEmail() %></td>
        <td><%= s.getCourse() %></td>
        <td>
            <a href="EditStudentServlet?id=<%=s.getId()%>">Edit</a> |
            <a href="DeleteStudentServlet?id=<%=s.getId()%>" onclick="return confirm('Delete?')">Delete</a>
        </td>
    </tr>
    <%
        }
    %>
</table>
<% } %>
</body>
</html>
