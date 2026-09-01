package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import myStudent.StudentDAO;
import util.CsrfUtil;
import util.ValidationUtil;

@WebServlet("/updateProcess")
public class UpdateProcessServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        final String view = "/WEB-INF/views/index.jsp";
        List<String> errors = new ArrayList<>();

        if (!CsrfUtil.isValid(request)) {
            errors.add("Your session expired. Please try again.");
        }

        int studentId = -1;
        try {
            studentId = Integer.parseInt(request.getParameter("student_id"));
        } catch (NumberFormatException e) {
            errors.add("Invalid student id.");
        }

        String[] requestedFields = request.getParameterValues("myfield");

        List<String> fieldKeys = new ArrayList<>();
        List<String> fieldValues = new ArrayList<>();

        if (errors.isEmpty()) {
            if (requestedFields == null || requestedFields.length == 0) {
                errors.add("Please check at least one field to update.");
            } else {
                for (String fieldKey : requestedFields) {
                    // Whitelist check: only known columns are ever allowed
                    // through, no matter what a forged request sends.
                    if (!StudentDAO.isUpdatable(fieldKey)) {
                        continue;
                    }
                    String value = request.getParameter(fieldKey + "Input");
                    if (ValidationUtil.isBlank(value)) {
                        errors.add("A value is required for the field you checked.");
                        continue;
                    }
                    if (fieldKey.equals("date_of_birth")) {
                        try {
                            LocalDate parsed = LocalDate.parse(value.trim());
                            if (parsed.isAfter(LocalDate.now())) {
                                errors.add("Date of Birth cannot be in the future.");
                                continue;
                            }
                        } catch (DateTimeParseException e) {
                            errors.add("Date of Birth is not a valid date.");
                            continue;
                        }
                    }
                    if (fieldKey.equals("phone_number") && !value.trim().matches("[0-9]{10}")) {
                        errors.add("Phone Number should contain exactly 10 digits.");
                        continue;
                    }
                    fieldKeys.add(fieldKey);
                    fieldValues.add(value.trim());
                }
            }
        }

        if (errors.isEmpty()) {
            try {
                int rows = dao.updateFields(studentId, fieldKeys, fieldValues);
                request.setAttribute("message",
                        rows > 0 ? "Update successful." : "Update failed: no matching record found.");
            } catch (SQLException e) {
                errors.add("Could not update student: " + e.getMessage());
            }
        }

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
        }

        // Re-select the same student so the update card stays open with fresh data.
        ViewHelper.populateIndexAttributes(request, dao);
        if (studentId >= 0) {
            try {
                request.setAttribute("selectedId", studentId);
                request.setAttribute("currentStudent", dao.findById(studentId));
            } catch (SQLException ignored) {
                // fall through, view just won't have a pre-filled row
            }
        }
        request.getRequestDispatcher(view).forward(request, response);
    }
}
