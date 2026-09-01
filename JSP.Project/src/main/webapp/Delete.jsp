<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Status</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --success: #10b981;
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
            max-width: 480px;
            background: #ffffff;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            padding: 40px 30px;
            text-align: center;
        }

        .status-icon-wrapper {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin-bottom: 20px;
        }

        .icon-success {
            background: #dcfce7;
            color: var(--success);
        }

        .icon-error {
            background: #fee2e2;
            color: var(--danger);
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

        .btn-action {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 28px;
            font-size: 14px;
            font-weight: 600;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--primary) 0%, #6366f1 100%);
            color: white;
            text-decoration: none;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
            transition: all 0.2s;
        }

        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(79, 70, 229, 0.4);
            color: white;
        }
    </style>
</head>
<body>

    <sql:setDataSource var="myDatabase" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/studentjsp" user="root" password="Thilsh70$"/>

    <sql:update dataSource="${myDatabase}" var="count">
        DELETE FROM student WHERE id = ?;
        <sql:param value="${param.student_id}"></sql:param>
    </sql:update>

    <div class="status-card">
        <c:choose>
            <c:when test="${count > 0}">
                <div class="status-icon-wrapper icon-success">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <h2>Record Deleted Successfully</h2>
                <p>The student record #${param.student_id} has been permanently removed from the database.</p>
            </c:when>
            <c:otherwise>
                <div class="status-icon-wrapper icon-error">
                    <i class="fa-solid fa-circle-xmark"></i>
                </div>
                <h2>Deletion Failed</h2>
                <p>No student record matching ID #${param.student_id} was found.</p>
            </c:otherwise>
        </c:choose>

        <a href="index.jsp" class="btn-action">
            <i class="fa-solid fa-house"></i> Return to Dashboard
        </a>
    </div>

</body>
</html>