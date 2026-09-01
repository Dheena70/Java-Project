<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Student Record</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --warning: #f59e0b;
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
            padding: 40px 20px;
            display: flex;
            justify-content: center;
        }

        .container {
            width: 100%;
            max-width: 800px;
        }

        .card {
            background: #ffffff;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            overflow: hidden;
        }

        .card-header {
            padding: 22px 28px;
            border-bottom: 1px solid var(--border-color);
            border-left: 4px solid var(--warning);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .card-header-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #fef3c7;
            color: var(--warning);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .card-header h2 {
            font-size: 18px;
            font-weight: 600;
        }

        .card-body {
            padding: 28px;
        }

        .form-control {
            width: 100%;
            padding: 11px 14px;
            font-size: 14px;
            border: 1.5px solid var(--border-color);
            border-radius: var(--radius-md);
            background-color: #fff;
            color: var(--text-main);
            outline: none;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
        }

        .search-row {
            display: flex;
            gap: 12px;
            margin-bottom: 20px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 11px 22px;
            font-size: 14px;
            font-weight: 600;
            border-radius: var(--radius-md);
            border: none;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, #6366f1 100%);
            color: white;
        }

        .btn-warning {
            background: linear-gradient(135deg, var(--warning) 0%, #fbbf24 100%);
            color: #78350f;
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #475569;
            border: 1px solid var(--border-color);
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .edit-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
            margin-top: 15px;
        }

        .edit-table tr {
            background-color: #f8fafc;
        }

        .edit-table td {
            padding: 12px 14px;
            border-top: 1px solid var(--border-color);
            border-bottom: 1px solid var(--border-color);
        }

        .edit-table td:first-child {
            border-left: 1px solid var(--border-color);
            border-top-left-radius: 10px;
            border-bottom-left-radius: 10px;
            width: 45px;
            text-align: center;
        }

        .edit-table td:last-child {
            border-right: 1px solid var(--border-color);
            border-top-right-radius: 10px;
            border-bottom-right-radius: 10px;
        }

        .checkbox-custom {
            width: 18px;
            height: 18px;
            cursor: pointer;
            accent-color: var(--warning);
        }
    </style>
</head>
<body>

<sql:setDataSource
  var="myDataSource"
  driver="com.mysql.cj.jdbc.Driver"
  url="jdbc:mysql://localhost:3306/studentjsp"
  user="root"
  password="Thilsh70$"
/>

<sql:query var="idQuery" dataSource="${myDataSource}">
    SELECT id FROM student ORDER BY id ASC;
</sql:query>

<div class="container">
    <div class="card">
        <div class="card-header">
            <div class="card-header-icon">
                <i class="fa-solid fa-user-pen"></i>
            </div>
            <h2>Update Student Record</h2>
        </div>

        <div class="card-body">
            <form action="Update.jsp" method="GET">
                <div class="search-row">
                    <select name="idinput" class="form-control" required>
                        <option value="" disabled selected>-- Select Student ID --</option>
                        <c:forEach var="row" items="${idQuery.rows}">
                            <option value="${row.id}" ${param.idinput == row.id ? 'selected' : ''}>Student ID: #${row.id}</option>
                        </c:forEach>
                    </select>
                    <button type="submit" class="btn btn-primary">
                        <i class="fa-solid fa-search"></i> Search
                    </button>
                </div>
            </form>

            <c:if test="${not empty param.idinput}">
                <sql:query var="student" dataSource="${myDataSource}">
                    SELECT * FROM student WHERE id = ?;
                    <sql:param value="${param.idinput}"></sql:param>
                </sql:query>
                
                <form action="Updateprocess.jsp" method="GET">
                    <input type="hidden" value="${param.idinput}" name="student_id">
                    <c:forEach var="row" items="${student.rows}">
                        <table class="edit-table">
                            <tr>
                                <td><input type="checkbox" name="myfield" value="first_name" class="checkbox-custom"></td>
                                <td style="width: 140px; font-weight: 500;">First Name</td>
                                <td><input type="text" name="first_nameInput" class="form-control" value="${row.first_name}"></td>
                            </tr>
                            <tr>
                                <td><input type="checkbox" name="myfield" value="last_name" class="checkbox-custom"></td>
                                <td style="font-weight: 500;">Last Name</td>
                                <td><input type="text" name="last_nameInput" class="form-control" value="${row.last_name}"></td>
                            </tr>
                            <tr>
                                <td><input type="checkbox" name="myfield" value="department" class="checkbox-custom"></td>
                                <td style="font-weight: 500;">Department</td>
                                <td>
                                    <select name="departmentInput" class="form-control">
                                        <option value="${row.department}">${row.department} (Current)</option>
                                        <option>Aeronautical engineering</option>
                                        <option>BioTech</option>
                                        <option>Civil Engineering</option>
                                        <option>Computer Science</option>
                                        <option>Computer Application</option>
                                        <option>Computer Engineering</option>
                                        <option>Electrical Communication Engineering</option>
                                        <option>Electrical and Electronics Engineering</option>
                                        <option>Mechanical Engineering</option>
                                        <option>Petrochemical Engineering</option>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td><input type="checkbox" name="myfield" value="phone_number" class="checkbox-custom"></td>
                                <td style="font-weight: 500;">Phone Number</td>
                                <td><input type="text" name="phone_numberInput" class="form-control" value="${row.phone_number}"></td>
                            </tr>
                            <tr>
                                <td><input type="checkbox" name="myfield" value="date_of_birth" class="checkbox-custom"></td>
                                <td style="font-weight: 500;">Date of Birth</td>
                                <td><input type="date" name="date_of_birthInput" class="form-control" value="${row.date_of_birth}"></td>
                            </tr>
                        </table>

                        <div style="margin-top: 20px; display: flex; justify-content: space-between;">
                            <a href="index.jsp" class="btn btn-secondary">
                                <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                            </a>
                            <button type="submit" class="btn btn-warning">
                                <i class="fa-solid fa-pen-to-square"></i> Save Changes
                            </button>
                        </div>
                    </c:forEach>
                </form>
            </c:if>

            <c:if test="${empty param.idinput}">
                <div style="margin-top: 20px;">
                    <a href="index.jsp" class="btn btn-secondary">
                        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </c:if>
        </div>
    </div>
</div>

</body>
</html>