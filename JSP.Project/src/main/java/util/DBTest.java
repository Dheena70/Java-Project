package util;

import java.sql.Connection;

public class DBTest {

    public static void main(String[] args) {

        try {
            Connection con = DBUtil.getConnection();

            System.out.println("================================");
            System.out.println("DATABASE CONNECTION SUCCESSFUL");
            System.out.println("Database: " + con.getCatalog());
            System.out.println("================================");

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}