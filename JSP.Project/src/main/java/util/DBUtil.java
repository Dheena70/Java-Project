package util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public final class DBUtil {

    private static final Properties PROPS = new Properties();

    static {
        try (InputStream in = DBUtil.class
                .getClassLoader()
                .getResourceAsStream("db.properties")) {

            if (in != null) {
                PROPS.load(in);
            } else {
                PROPS.setProperty("db.driver", "com.mysql.cj.jdbc.Driver");
                PROPS.setProperty("db.url", "jdbc:mysql://localhost:3306/studentjsp?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
                PROPS.setProperty("db.user", "root");
                PROPS.setProperty("db.password", "Thilsh70$");
            }

            Class.forName(PROPS.getProperty("db.driver", "com.mysql.cj.jdbc.Driver"));
        } catch (IOException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    private DBUtil() {
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
            PROPS.getProperty("db.url", "jdbc:mysql://localhost:3306/studentjsp?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"),
            PROPS.getProperty("db.user", "root"),
            PROPS.getProperty("db.password", "Thilsh70$")
        );
    }
}