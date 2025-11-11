package com.myproject.sims.servlet;

import com.myproject.sims.dao.StudentDAO;
import com.myproject.sims.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AddStudentServlet")
public class AddStudentServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");

        Student s = new Student(name, email, course);
        StudentDAO.addStudent(s);

        response.sendRedirect(request.getContextPath() + "/ViewStudentsServlet");
    }
}
