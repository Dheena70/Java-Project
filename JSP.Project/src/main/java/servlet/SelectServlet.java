package servlet;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import myStudent.StudentDAO;

@WebServlet("/select")
public class SelectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("students", dao.findAll());
        } catch (SQLException e) {
            request.setAttribute("errors", java.util.List.of("Could not load students: " + e.getMessage()));
        }
        request.getRequestDispatcher("/WEB-INF/views/select.jsp").forward(request, response);
    }
}
