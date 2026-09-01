package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import myStudent.Student;
import myStudent.StudentDAO;
import util.CsrfUtil;
import util.ValidationUtil;

@WebServlet("/insert")
public class InsertServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        final String view = "/WEB-INF/views/index.jsp";
        ViewHelper.populateIndexAttributes(request, dao);

        if (!CsrfUtil.isValid(request)) {
            request.setAttribute("errors", List.of("Your session expired. Please try again."));
            request.getRequestDispatcher(view).forward(request, response);
            return;
        }

        String firstName = request.getParameter("fName");
        String lastName = request.getParameter("lName");
        String registerNumber = request.getParameter("regNum");
        String email = request.getParameter("email");
        String gender = request.getParameter("gender");
        String department = request.getParameter("dept");
        String cgpa = request.getParameter("cgpa");
        String phone = request.getParameter("phone");
        String dob = request.getParameter("dDate");

        List<String> errors = ValidationUtil.validateStudent(
                firstName, lastName, registerNumber, email, gender, department, cgpa, phone, dob);

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher(view).forward(request, response);
            return;
        }

        Student s = new Student();
        s.setFirstName(firstName.trim());
        s.setLastName(lastName.trim());
        s.setRegisterNumber(registerNumber.trim());
        s.setEmail(email.trim());
        s.setGender(gender.trim());
        s.setDepartment(department.trim());
        s.setCgpa(cgpa.trim());
        s.setPhoneNumber(phone.trim());
        s.setDateOfBirth(dob.trim());

        try {
            int rows = dao.insert(s);
            request.setAttribute("message", rows + " row(s) inserted successfully.");
        } catch (SQLException e) {
            request.setAttribute("errors", List.of("Could not save student: " + e.getMessage()));
        }

        request.getRequestDispatcher(view).forward(request, response);
    }
}
