package com.example.servlet;

import com.example.dao.StudentDAO;
import myStudent.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SelectServlet", urlPatterns = {"/select"})
public class SelectServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        StudentDAO dao = new StudentDAO(getServletContext());
        try {
            List<Student> students = dao.getAllStudents();
            req.setAttribute("students", students);
            req.getRequestDispatcher("/select.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Unable to load students: " + e.getMessage());
            req.getRequestDispatcher("/select.jsp").forward(req, resp);
        }
    }
}
