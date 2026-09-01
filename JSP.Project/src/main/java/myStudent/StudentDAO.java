package myStudent;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import util.DBUtil;

public class StudentDAO {

    private static final Map<String, String> UPDATABLE_COLUMNS = new LinkedHashMap<>();
    static {
        UPDATABLE_COLUMNS.put("register_number", "register_number");
        UPDATABLE_COLUMNS.put("first_name", "first_name");
        UPDATABLE_COLUMNS.put("last_name", "last_name");
        UPDATABLE_COLUMNS.put("email", "email");
        UPDATABLE_COLUMNS.put("gender", "gender");
        UPDATABLE_COLUMNS.put("department", "department");
        UPDATABLE_COLUMNS.put("cgpa", "cgpa");
        UPDATABLE_COLUMNS.put("phone_number", "phone_number");
        UPDATABLE_COLUMNS.put("date_of_birth", "date_of_birth");
    }

    public static boolean isUpdatable(String fieldKey) {
        return UPDATABLE_COLUMNS.containsKey(fieldKey);
    }

    public List<Integer> findAllIds() throws SQLException {
        String sql = "SELECT id FROM student ORDER BY id ASC";
        List<Integer> ids = new ArrayList<>();
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ids.add(rs.getInt("id"));
            }
        }
        return ids;
    }

    public List<Student> findAll() throws SQLException {
        String sql = "SELECT * FROM student ORDER BY id ASC";
        List<Student> students = new ArrayList<>();
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                students.add(mapRow(rs));
            }
        }
        return students;
    }

    public Student findById(int id) throws SQLException {
        String sql = "SELECT * FROM student WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapRow(rs) : null;
            }
        }
    }

    public int insert(Student s) throws SQLException {
        String sql = "INSERT INTO student (register_number, first_name, last_name, email, gender, department, cgpa, phone_number, date_of_birth) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getRegisterNumber());
            ps.setString(2, s.getFirstName());
            ps.setString(3, s.getLastName());
            ps.setString(4, s.getEmail());
            ps.setString(5, s.getGender());
            ps.setString(6, s.getDepartment());
            
            try {
                if (s.getCgpa() != null && !s.getCgpa().trim().isEmpty()) {
                    ps.setDouble(7, Double.parseDouble(s.getCgpa().trim()));
                } else {
                    ps.setDouble(7, 0.0);
                }
            } catch (NumberFormatException nfe) {
                ps.setDouble(7, 0.0);
            }

            ps.setString(8, s.getPhoneNumber());
            
            if (s.getDateOfBirth() != null && !s.getDateOfBirth().trim().isEmpty()) {
                try {
                    ps.setDate(9, Date.valueOf(s.getDateOfBirth().trim()));
                } catch (IllegalArgumentException iae) {
                    // Try DD-MM-YYYY format if sent like that
                    try {
                        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd-MM-yyyy");
                        java.util.Date d = sdf.parse(s.getDateOfBirth().trim());
                        ps.setDate(9, new Date(d.getTime()));
                    } catch (Exception ex) {
                        ps.setNull(9, java.sql.Types.DATE);
                    }
                }
            } else {
                ps.setNull(9, java.sql.Types.DATE);
            }

            return ps.executeUpdate();
        }
    }

    public int updateFields(int id, List<String> fieldKeys, List<String> fieldValues) throws SQLException {
        if (fieldKeys.isEmpty()) {
            return 0;
        }
        StringBuilder sql = new StringBuilder("UPDATE student SET ");
        for (int i = 0; i < fieldKeys.size(); i++) {
            String column = UPDATABLE_COLUMNS.get(fieldKeys.get(i));
            if (column == null) {
                throw new SQLException("Unknown field: " + fieldKeys.get(i));
            }
            sql.append(column).append(" = ?");
            if (i < fieldKeys.size() - 1) {
                sql.append(", ");
            }
        }
        sql.append(" WHERE id = ?");

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            int idx = 1;
            for (int i = 0; i < fieldKeys.size(); i++) {
                String key = fieldKeys.get(i);
                String val = fieldValues.get(i);
                if ("date_of_birth".equals(key)) {
                    try {
                        ps.setDate(idx++, Date.valueOf(val));
                    } catch (Exception ex) {
                        ps.setNull(idx - 1, java.sql.Types.DATE);
                    }
                } else if ("cgpa".equals(key)) {
                    try {
                        ps.setDouble(idx++, Double.parseDouble(val));
                    } catch (Exception ex) {
                        ps.setDouble(idx - 1, 0.0);
                    }
                } else {
                    ps.setString(idx++, val);
                }
            }
            ps.setInt(idx, id);
            return ps.executeUpdate();
        }
    }

    public int delete(int id) throws SQLException {
        String sql = "DELETE FROM student WHERE id = ?";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate();
        }
    }

    private Student mapRow(ResultSet rs) throws SQLException {
        Student s = new Student();
        s.setId(rs.getInt("id"));
        
        try { s.setRegisterNumber(rs.getString("register_number")); } catch (Exception ignored) {}
        try { s.setFirstName(rs.getString("first_name")); } catch (Exception ignored) {}
        try { s.setLastName(rs.getString("last_name")); } catch (Exception ignored) {}
        try { s.setEmail(rs.getString("email")); } catch (Exception ignored) {}
        try { s.setGender(rs.getString("gender")); } catch (Exception ignored) {}
        try { s.setDepartment(rs.getString("department")); } catch (Exception ignored) {}
        try { s.setCgpa(String.valueOf(rs.getDouble("cgpa"))); } catch (Exception ignored) {}
        try { s.setPhoneNumber(rs.getString("phone_number")); } catch (Exception ignored) {}
        
        try {
            Date dob = rs.getDate("date_of_birth");
            s.setDateOfBirth(dob != null ? dob.toString() : null);
        } catch (Exception ignored) {}
        
        return s;
    }
}
