package com.example.dao;

import com.example.util.DBUtil;
import myStudent.Student;

import javax.servlet.ServletContext;
import javax.sql.DataSource;
import java.sql.*;
import java.util.*;

public class StudentDAO {
    private final DataSource ds;
    private final ServletContext ctx;

    public StudentDAO(ServletContext ctx) {
        this.ctx = ctx;
        this.ds = DBUtil.lookupDataSource(ctx);
    }

    private Connection getConnection() throws SQLException {
        if (ds != null) return ds.getConnection();
        return DBUtil.getConnectionFromEnv();
    }

    public List<Integer> getAllIds() throws SQLException {
        List<Integer> ids = new ArrayList<>();
        String sql = "SELECT id FROM student ORDER BY id ASC";
        try (Connection c = getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) ids.add(rs.getInt("id"));
        }
        return ids;
    }

    public List<Student> getAllStudents() throws SQLException {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT * FROM student";
        try (Connection c = getConnection(); PreparedStatement ps = c.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Student s = mapRow(rs);
                list.add(s);
            }
        }
        return list;
    }

    public Student findById(int id) throws SQLException {
        String sql = "SELECT * FROM student WHERE id = ?";
        try (Connection c = getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        }
        return null;
    }

    public int insert(Student s) throws SQLException {
        String sql = "INSERT INTO student(first_name,last_name,department,phone_number,date_of_birth) VALUES (?,?,?,?,?)";
        try (Connection c = getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, s.getFirstName());
            ps.setString(2, s.getLastName());
            ps.setString(3, s.getDepartment());
            ps.setString(4, s.getPhoneNumber());
            ps.setString(5, s.getDateOfBirth());
            int affected = ps.executeUpdate();
            if (affected > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        s.setId(rs.getInt(1));
                    }
                }
            }
            return affected;
        }
    }

    public int delete(int id) throws SQLException {
        String sql = "DELETE FROM student WHERE id = ?";
        try (Connection c = getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate();
        }
    }

    public int update(int id, Map<String, String> fields) throws SQLException {
        if (fields == null || fields.isEmpty()) return 0;
        // Whitelist allowed columns
        Set<String> allowed = new HashSet<>(Arrays.asList("first_name","last_name","department","phone_number","date_of_birth"));
        StringBuilder sb = new StringBuilder("UPDATE student SET ");
        List<String> useCols = new ArrayList<>();
        for (String k : fields.keySet()) {
            if (!allowed.contains(k)) throw new SQLException("Invalid field: " + k);
            useCols.add(k);
        }
        for (int i = 0; i < useCols.size(); i++) {
            sb.append(useCols.get(i)).append(" = ?");
            if (i < useCols.size() - 1) sb.append(", ");
        }
        sb.append(" WHERE id = ?");
        try (Connection c = getConnection(); PreparedStatement ps = c.prepareStatement(sb.toString())) {
            int idx = 1;
            for (String col : useCols) {
                ps.setString(idx++, fields.get(col));
            }
            ps.setInt(idx, id);
            return ps.executeUpdate();
        }
    }

    private Student mapRow(ResultSet rs) throws SQLException {
        Student s = new Student();
        s.setId(rs.getInt("id"));
        s.setFirstName(rs.getString("first_name"));
        s.setLastName(rs.getString("last_name"));
        s.setDepartment(rs.getString("department"));
        s.setPhoneNumber(rs.getString("phone_number"));
        s.setDateOfBirth(rs.getString("date_of_birth"));
        return s;
    }
}
