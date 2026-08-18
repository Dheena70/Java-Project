package com.example.servlet;

import com.example.dao.StudentDAO;
import myStudent.Student;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;

@WebServlet(name = "InsertServlet", urlPatterns = {"/insert"})
public class InsertServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String first = req.getParameter("fName");
        String last = req.getParameter("lName");
        String dept = req.getParameter("dept");
        String phone = req.getParameter("phone");
        String dDate = req.getParameter("dDate");

        // Basic validation
        StringBuilder errors = new StringBuilder();
        if (first == null || first.trim().isEmpty()) errors.append("First Name is required.\n");
        if (last == null || last.trim().isEmpty()) errors.append("Last Name is required.\n");
        if (dept == null || dept.trim().isEmpty()) errors.append("Department is required.\n");
        if (phone == null || !phone.trim().matches("\\d{10}")) errors.append("Phone must be exactly 10 digits.\n");
        if (dDate == null || dDate.trim().isEmpty()) errors.append("Date of birth is required.\n");

        if (errors.length() > 0) {
            req.setAttribute("errors", errors.toString());
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        Student s = new Student();
        s.setFirstName(first.trim());
        s.setLastName(last.trim());
        s.setDepartment(dept.trim());
        s.setPhoneNumber(phone.trim());
        s.setDateOfBirth(dDate.trim());

        StudentDAO dao = new StudentDAO(getServletContext());
        try {
            int inserted = dao.insert(s);
            req.setAttribute("message", inserted + " row(s) inserted. ID: " + s.getId());
        } catch (Exception e) {
            req.setAttribute("errors", "Insert failed: " + e.getMessage());
        }
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect(req.getContextPath() + "/index");
    }
}
