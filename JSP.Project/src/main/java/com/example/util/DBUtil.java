package com.example.util;

import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.servlet.ServletContext;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DBUtil {
    private DBUtil() {}

    /**
     * Try to obtain a DataSource from the ServletContext (placed there by a listener),
     * or via JNDI name "java:comp/env/jdbc/studentdb". If not available, caller
     * can fallback to DriverManager using environment variables.
     */
    public static DataSource lookupDataSource(ServletContext ctx) {
        if (ctx != null) {
            Object ds = ctx.getAttribute("myDataSource");
            if (ds instanceof DataSource) return (DataSource) ds;
        }

        try {
            InitialContext ic = new InitialContext();
            Object o = ic.lookup("java:comp/env/jdbc/studentdb");
            if (o instanceof DataSource) return (DataSource) o;
        } catch (NamingException e) {
            // ignore - caller will fallback
        }
        return null;
    }

    /**
     * Fallback method to obtain a JDBC Connection using environment variables.
     * Environment variables used:
     *   DB_URL, DB_USER, DB_PASS
     */
    public static Connection getConnectionFromEnv() throws SQLException {
        String url = System.getenv("DB_URL");
        String user = System.getenv("DB_USER");
        String pass = System.getenv("DB_PASS");
        if (url == null) throw new SQLException("DB_URL not configured in environment");
        return DriverManager.getConnection(url, user, pass);
    }
}
