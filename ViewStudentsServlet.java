package com.myproject.sims.servlet;

import com.myproject.sims.dao.StudentDAO;
import com.myproject.sims.model.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewStudentsServlet")
public class ViewStudentsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = StudentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("/view-students.jsp").forward(request, response);
    }
}
