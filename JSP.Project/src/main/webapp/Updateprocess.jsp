<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Status</title>
</head>
<body style="font-family: Arial; text-align: center; padding-top: 40px;">
<%
    Connection con = null;
    PreparedStatement ps = null;

    try {
        // 1. Grab parameters sent from the form
        int myid = Integer.parseInt(request.getParameter("student_id"));
        String[] myfield = request.getParameterValues("myfield");

        if (myfield != null && myfield.length > 0) {
            // 2. Core Java String Builder: Construct the dynamic update statement
            StringBuilder queryBuilder = new StringBuilder("UPDATE student SET ");
            for (int i = 0; i < myfield.length; i++) {
                queryBuilder.append(myfield[i]).append(" = ?");
                if (i < myfield.length - 1) {
                    queryBuilder.append(", ");
                }
            }
            queryBuilder.append(" WHERE id = ?");

            // 3. Core Java JDBC Connection Pipeline Setup
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentjsp", "root", "Thilsh70$");
            
            ps = con.prepareStatement(queryBuilder.toString());

            // 4. Core Java Parameter Loop: Map user inputs dynamically to the '?' placeholders
            int paramIndex = 1;
            for (int i = 0; i < myfield.length; i++) {
                String fieldname = myfield[i] + "Input";
                
                if (myfield[i].equals("date_of_birth")) {
                    SimpleDateFormat sdate = new SimpleDateFormat("yyyy-MM-dd");    
                    java.util.Date jdate = sdate.parse(request.getParameter(fieldname));
                    java.sql.Date sqldate = new java.sql.Date(jdate.getTime());
                    ps.setDate(paramIndex++, sqldate);
                } else {
                    String myvalue = request.getParameter(fieldname);
                    ps.setString(paramIndex++, myvalue);
                }
            }
            
            // Map final WHERE clause parameter constraint
            ps.setInt(paramIndex, myid);

            // 5. Execute Query
            int result = ps.executeUpdate();
            if (result > 0) {
                out.println("<h2 style='color: green;'>Update Successful!!!</h2>");
            } else {
                out.println("<h2 style='color: red;'>Update Failed: No matching record found.</h2>");
            }
        } else {
            out.println("<h2 style='color: orange;'>Warning: No fields were selected for update.</h2>");
        }
    } catch (Exception e) {
        out.println("<h2 style='color: red;'>Error Processing Update: " + e.getMessage() + "</h2>");
        e.printStackTrace();
    } finally {
        // 6. Safe Cleanup to prevent memory leaks
        if (ps != null) try { ps.close(); } catch (Exception e) {}
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
%>
    <br><br>
    <form action="index.jsp">
        <input type="submit" value="back" style="background-color: brown; color: white; padding: 10px 20px; border: none; cursor: pointer;">
    </form>
</body>
</html>