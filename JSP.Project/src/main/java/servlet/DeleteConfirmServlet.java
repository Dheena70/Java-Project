package servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import myStudent.Student;
import myStudent.StudentDAO;
import util.CsrfUtil;

@WebServlet("/deleteConfirm")
public class DeleteConfirmServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("csrfToken", CsrfUtil.getOrCreateToken(request.getSession()));
        try {
            int id = Integer.parseInt(request.getParameter("student_id"));
            Student student = dao.findById(id);
            request.setAttribute("student", student);
        } catch (NumberFormatException | SQLException e) {
            request.setAttribute("errors", java.util.List.of("Student not found."));
        }
        request.getRequestDispatcher("/WEB-INF/views/confirmDelete.jsp").forward(request, response);
    }
}
