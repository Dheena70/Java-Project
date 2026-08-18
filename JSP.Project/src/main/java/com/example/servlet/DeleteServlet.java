package com.example.servlet;

import com.example.dao.StudentDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "DeleteServlet", urlPatterns = {"/delete"})
public class DeleteServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("student_id");
        if (idStr == null || idStr.trim().isEmpty()) {
            req.setAttribute("errors", "Student id is required.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }
        int id = Integer.parseInt(idStr);
        StudentDAO dao = new StudentDAO(getServletContext());
        try {
            int deleted = dao.delete(id);
            if (deleted > 0) req.setAttribute("message", "Record Deleted Successfully!");
            else req.setAttribute("errors", "Deletion failed: record not found.");
        } catch (Exception e) {
            req.setAttribute("errors", "Deletion failed: " + e.getMessage());
        }
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect(req.getContextPath() + "/index");
    }
}
