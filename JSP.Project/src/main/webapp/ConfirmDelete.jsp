<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirm Record Deletion</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --danger: #ef4444;
            --danger-hover: #dc2626;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --shadow-lg: 0 10px 25px -3px rgba(0,0,0,0.08), 0 4px 6px -4px rgba(0,0,0,0.04);
            --radius-md: 12px;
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

        .delete-card {
            width: 100%;
            max-width: 580px;
            background: #ffffff;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            overflow: hidden;
        }

        .card-banner {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            padding: 25px;
            text-align: center;
            border-bottom: 1px solid #fca5a5;
        }

        .warning-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: #ffffff;
            color: var(--danger);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            box-shadow: 0 4px 10px rgba(239, 68, 68, 0.2);
            margin-bottom: 12px;
        }

        .card-banner h2 {
            font-size: 20px;
            font-weight: 700;
            color: #991b1b;
        }

        .card-banner p {
            font-size: 13px;
            color: #b91c1c;
            margin-top: 4px;
        }

        .card-body {
            padding: 28px;
        }

        .profile-grid {
            display: grid;
            grid-template-columns: 140px 1fr;
            gap: 12px 16px;
            background-color: #f8fafc;
            padding: 20px;
            border-radius: var(--radius-md);
            border: 1px solid var(--border-color);
            margin-bottom: 25px;
        }

        .grid-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--text-muted);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .grid-value {
            font-size: 14px;
            font-weight: 500;
            color: var(--text-main);
        }

        .card-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 24px;
            font-size: 14px;
            font-weight: 600;
            border-radius: var(--radius-md);
            border: none;
            cursor: pointer;
            transition: all 0.2s ease;
            text-decoration: none;
        }

        .btn-cancel {
            background-color: #f1f5f9;
            color: #475569;
            border: 1px solid var(--border-color);
        }

        .btn-cancel:hover {
            background-color: #e2e8f0;
            color: var(--text-main);
        }

        .btn-danger {
            background: linear-gradient(135deg, var(--danger) 0%, #dc2626 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.3);
        }

        .btn-danger:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(239, 68, 68, 0.4);
        }
    </style>
</head>
<body>

<sql:setDataSource var="myDatabase" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/studentjsp" user="root" password="Thilsh70$"/>

<sql:query var="deleteQuery" dataSource="${myDatabase}">
    SELECT * FROM student WHERE id = ?;
    <sql:param value="${param.student_id}"></sql:param>
</sql:query>

<div class="delete-card">
    <div class="card-banner">
        <div class="warning-icon">
            <i class="fa-solid fa-triangle-exclamation"></i>
        </div>
        <h2>Confirm Student Profile Deletion</h2>
        <p>This action cannot be undone. Please verify the student details below.</p>
    </div>

    <div class="card-body">
        <c:forEach var="row" items="${deleteQuery.rows}">
            <div class="profile-grid">
                <div class="grid-label"><i class="fa-solid fa-id-card"></i> Student ID</div>
                <div class="grid-value"><strong>#${row.id}</strong></div>

                <div class="grid-label"><i class="fa-solid fa-user"></i> Full Name</div>
                <div class="grid-value">${row.first_name} ${row.last_name}</div>

                <div class="grid-label"><i class="fa-solid fa-building-columns"></i> Department</div>
                <div class="grid-value">${row.department}</div>

                <div class="grid-label"><i class="fa-solid fa-phone"></i> Phone Number</div>
                <div class="grid-value">${row.phone_number}</div>

                <div class="grid-label"><i class="fa-solid fa-calendar-day"></i> Date of Birth</div>
                <div class="grid-value">${row.date_of_birth}</div>
            </div>
        </c:forEach>

        <form action="Delete.jsp" method="GET" onsubmit="return confirm('⚠️ Final Warning: Are you absolutely sure you want to permanently delete this student record?');">
            <input type="hidden" name="student_id" value="${param.student_id}">
            <div class="card-actions">
                <a href="index.jsp" class="btn btn-cancel">
                    <i class="fa-solid fa-xmark"></i> Cancel
                </a>
                <button type="submit" class="btn btn-danger">
                    <i class="fa-solid fa-trash-can"></i> Permanently Delete Record
                </button>
            </div>
        </form>
    </div>
</div>

</body>
</html>