package servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import myStudent.StudentDAO;
import util.CsrfUtil;

@WebServlet("/delete")
public class DeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!CsrfUtil.isValid(request)) {
            request.setAttribute("errors", java.util.List.of("Your session expired. Please try again."));
            request.getRequestDispatcher("/WEB-INF/views/confirmDelete.jsp").forward(request, response);
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("student_id"));
            int rows = dao.delete(id);
            request.setAttribute("deleted", rows > 0);
        } catch (NumberFormatException | SQLException e) {
            request.setAttribute("deleted", false);
            request.setAttribute("errorMessage", e.getMessage());
        }
        request.getRequestDispatcher("/WEB-INF/views/deleteResult.jsp").forward(request, response);
    }
}
