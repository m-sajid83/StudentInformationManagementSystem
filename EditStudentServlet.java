package com.myproject.sims.servlet;

import com.myproject.sims.dao.StudentDAO;
import com.myproject.sims.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/EditStudentServlet")
public class EditStudentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        int id = Integer.parseInt(idStr);
        Student s = StudentDAO.getStudentById(id);
        request.setAttribute("student", s);
        request.getRequestDispatcher("/update-student.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        Student s = new Student(id, name, email, course);
        StudentDAO.updateStudent(s);
        response.sendRedirect(request.getContextPath() + "/ViewStudentsServlet");
    }
}
