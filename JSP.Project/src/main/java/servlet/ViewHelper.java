package servlet;

import java.sql.SQLException;
import java.util.Collections;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;

import myStudent.Student;
import myStudent.StudentDAO;
import util.CsrfUtil;

final class ViewHelper {

    private ViewHelper() {
    }

    static void populateIndexAttributes(HttpServletRequest request, StudentDAO dao) {
        request.setAttribute("csrfToken", CsrfUtil.getOrCreateToken(request.getSession()));
        
        try {
            List<Student> students = dao.findAll();
            request.setAttribute("studentList", students);
            request.setAttribute("idList", dao.findAllIds());
        } catch (SQLException e) {
            request.setAttribute("studentList", Collections.emptyList());
            request.setAttribute("idList", Collections.emptyList());
        }

        String idInput = request.getParameter("idinput");
        if (idInput != null && !idInput.trim().isEmpty()) {
            try {
                int id = Integer.parseInt(idInput.trim());
                Student current = dao.findById(id);
                request.setAttribute("selectedId", id);
                request.setAttribute("currentStudent", current);
            } catch (NumberFormatException | SQLException ignored) {
            }
        }
    }
}
