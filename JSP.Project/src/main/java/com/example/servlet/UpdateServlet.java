package com.example.servlet;

import com.example.dao.StudentDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(name = "UpdateServlet", urlPatterns = {"/update"})
public class UpdateServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("student_id");
        String[] fields = req.getParameterValues("myfield");
        if (idStr == null || idStr.trim().isEmpty()) {
            req.setAttribute("errors", "Student id is required.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }
        int id = Integer.parseInt(idStr);
        Map<String, String> map = new HashMap<>();
        if (fields != null) {
            for (String f : fields) {
                String pname = f + "Input";
                String val = req.getParameter(pname);
                if (val != null) map.put(f, val.trim());
            }
        }
        if (map.isEmpty()) {
            req.setAttribute("errors", "No fields selected for update.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }
        StudentDAO dao = new StudentDAO(getServletContext());
        try {
            int updated = dao.update(id, map);
            req.setAttribute("message", updated + " row(s) updated.");
        } catch (Exception e) {
            req.setAttribute("errors", "Update failed: " + e.getMessage());
        }
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect(req.getContextPath() + "/index");
    }
}
