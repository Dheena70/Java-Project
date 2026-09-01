<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Status</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --success: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --shadow-lg: 0 10px 25px -3px rgba(0,0,0,0.08), 0 4px 6px -4px rgba(0,0,0,0.04);
            --radius-lg: 16px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #f1f5f9 0%, #e2e8f0 100%);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .status-card {
            width: 100%;
            max-width: 500px;
            background: #ffffff;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            padding: 40px 30px;
            text-align: center;
        }

        .status-icon-wrapper {
            width: 76px;
            height: 76px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            margin-bottom: 20px;
        }

        .icon-success {
            background: #dcfce7;
            color: var(--success);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
        }

        .icon-warning {
            background: #fef3c7;
            color: var(--warning);
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.2);
        }

        .icon-error {
            background: #fee2e2;
            color: var(--danger);
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.2);
        }

        .status-card h2 {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .status-card p {
            font-size: 14px;
            color: var(--text-muted);
            margin-bottom: 30px;
        }

        .btn-group {
            display: flex;
            gap: 12px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 24px;
            font-size: 14px;
            font-weight: 600;
            border-radius: 12px;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, #6366f1 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #475569;
            border: 1px solid var(--border-color);
        }

        .btn:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="status-card">
<%
    Connection con = null;
    PreparedStatement ps = null;
    String statusType = "error";
    String title = "Update Failed";
    String message = "An error occurred while updating the record.";

    try {
        int myid = Integer.parseInt(request.getParameter("student_id"));
        String[] myfield = request.getParameterValues("myfield");

        if (myfield != null && myfield.length > 0) {
            StringBuilder queryBuilder = new StringBuilder("UPDATE student SET ");
            for (int i = 0; i < myfield.length; i++) {
                queryBuilder.append(myfield[i]).append(" = ?");
                if (i < myfield.length - 1) {
                    queryBuilder.append(", ");
                }
            }
            queryBuilder.append(" WHERE id = ?");

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentjsp", "root", "Thilsh70$");
            ps = con.prepareStatement(queryBuilder.toString());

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
            
            ps.setInt(paramIndex, myid);

            int result = ps.executeUpdate();
            if (result > 0) {
                statusType = "success";
                title = "Student Details Updated!";
                message = "The selected profile fields for Student #" + myid + " were updated successfully.";
            } else {
                statusType = "error";
                title = "No Records Updated";
                message = "Could not find a student matching ID #" + myid;
            }
        } else {
            statusType = "warning";
            title = "No Fields Selected";
            message = "Please select at least one field checkbox to update.";
        }
    } catch (Exception e) {
        statusType = "error";
        title = "Database Error";
        message = e.getMessage();
        e.printStackTrace();
    } finally {
        if (ps != null) try { ps.close(); } catch (Exception e) {}
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
%>

    <% if ("success".equals(statusType)) { %>
        <div class="status-icon-wrapper icon-success">
            <i class="fa-solid fa-check-double"></i>
        </div>
        <h2 style="color: #065f46;"><%=title%></h2>
    <% } else if ("warning".equals(statusType)) { %>
        <div class="status-icon-wrapper icon-warning">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h2 style="color: #92400e;"><%=title%></h2>
    <% } else { %>
        <div class="status-icon-wrapper icon-error">
            <i class="fa-solid fa-circle-exclamation"></i>
        </div>
        <h2 style="color: #991b1b;"><%=title%></h2>
    <% } %>

    <p><%=message%></p>

    <div class="btn-group">
        <a href="index.jsp" class="btn btn-secondary">
            <i class="fa-solid fa-arrow-left"></i> Dashboard
        </a>
        <a href="select.jsp" class="btn btn-primary">
            <i class="fa-solid fa-users"></i> View Students
        </a>
    </div>
</div>

</body>
</html>