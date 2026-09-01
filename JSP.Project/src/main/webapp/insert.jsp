<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Status</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --success: #10b981;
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
            background: #dcfce7;
            color: var(--success);
            margin-bottom: 20px;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
        }

        .status-card h2 {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 8px;
            color: #065f46;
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

<sql:setDataSource
    var="myDatabase"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/studentjsp"
    user="root"
    password="Thilsh70$"/>

<%
    String fName = request.getParameter("fName");
    String lName = request.getParameter("lName");
    String dept = request.getParameter("dept");
    String phNo = request.getParameter("phone");
    String dDate = request.getParameter("dDate");
%>

<sql:update dataSource="${myDatabase}" var="rowsAffected">
    INSERT INTO student(first_name, last_name, department, phone_number, date_of_birth) 
    VALUES (?, ?, ?, ?, ?);
    <sql:param value="<%=fName%>"/>
    <sql:param value="<%=lName%>"/>
    <sql:param value="<%=dept%>"/>
    <sql:param value="<%=phNo%>"/>
    <sql:param value="<%=dDate%>"/>
</sql:update>

<div class="status-card">
    <div class="status-icon-wrapper">
        <i class="fa-solid fa-circle-check"></i>
    </div>
    <h2>Student Enrolled Successfully!</h2>
    <p>Record for <strong><%=fName%> <%=lName%></strong> has been registered in the database (${rowsAffected} row inserted).</p>

    <div class="btn-group">
        <a href="index.jsp" class="btn btn-secondary">
            <i class="fa-solid fa-plus"></i> Add Another
        </a>
        <a href="select.jsp" class="btn btn-primary">
            <i class="fa-solid fa-users"></i> View All Records
        </a>
    </div>
</div>

</body>
</html>