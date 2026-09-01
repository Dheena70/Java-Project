package util;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

/**
 * Server-side validation shared by every servlet that writes student data.
 * The original project only validated in Process.jsp, but insert.jsp could
 * be hit directly and skip validation entirely. Centralizing it here and
 * calling it from the servlet that actually performs the write closes that
 * gap.
 */
public final class ValidationUtil {

    private static final Pattern NAME = Pattern.compile("[A-Za-z ]{1,50}");
    private static final Pattern PHONE = Pattern.compile("[0-9]{10}");
    private static final Pattern EMAIL = Pattern.compile("^[\\w.+-]+@[\\w-]+\\.[A-Za-z]{2,}$");
    private static final Pattern CGPA = Pattern.compile("^(10(\\.0{1,2})?|[0-9](\\.[0-9]{1,2})?)$");

    private ValidationUtil() {
    }

    public static List<String> validateStudent(String firstName, String lastName, String registerNumber,
            String email, String gender, String department, String cgpa, String phone, String dob) {
        List<String> errors = new ArrayList<>();

        if (isBlank(firstName)) {
            errors.add("First Name is required.");
        } else if (!NAME.matcher(firstName.trim()).matches()) {
            errors.add("First Name should contain only alphabets.");
        }

        if (isBlank(lastName)) {
            errors.add("Last Name is required.");
        } else if (!NAME.matcher(lastName.trim()).matches()) {
            errors.add("Last Name should contain only alphabets.");
        }

        if (isBlank(registerNumber)) {
            errors.add("Register Number is required.");
        }

        if (isBlank(email)) {
            errors.add("Email is required.");
        } else if (!EMAIL.matcher(email.trim()).matches()) {
            errors.add("Email is not a valid email address.");
        }

        if (isBlank(gender) || !(gender.equals("Male") || gender.equals("Female"))) {
            errors.add("Gender is required.");
        }

        if (isBlank(department)) {
            errors.add("Department is required.");
        }

        if (isBlank(cgpa)) {
            errors.add("CGPA is required.");
        } else if (!CGPA.matcher(cgpa.trim()).matches()) {
            errors.add("CGPA must be a number between 0 and 10.");
        }

        if (isBlank(phone)) {
            errors.add("Phone Number is required.");
        } else if (!PHONE.matcher(phone.trim()).matches()) {
            errors.add("Phone Number should contain exactly 10 digits.");
        }

        if (isBlank(dob)) {
            errors.add("Date of Birth is required.");
        } else {
            try {
                LocalDate parsed = LocalDate.parse(dob.trim());
                if (parsed.isAfter(LocalDate.now())) {
                    errors.add("Date of Birth cannot be in the future.");
                } else if (parsed.isBefore(LocalDate.now().minusYears(100))) {
                    errors.add("Date of Birth is not realistic.");
                }
            } catch (DateTimeParseException e) {
                errors.add("Date of Birth is not a valid date.");
            }
        }

        return errors;
    }

    public static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}
