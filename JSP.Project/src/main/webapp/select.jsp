<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Records Explorer</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --info: #0ea5e9;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --shadow-md: 0 4px 6px -1px rgba(0,0,0,0.07), 0 2px 4px -2px rgba(0,0,0,0.05);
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
            padding: 40px 20px 60px;
            display: flex;
            justify-content: center;
        }

        .container {
            width: 100%;
            max-width: 1200px;
        }

        .card {
            background: var(--card-bg);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            overflow: hidden;
        }

        .card-header {
            padding: 24px 30px;
            background: #ffffff;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
        }

        .header-title {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .header-icon {
            width: 46px;
            height: 46px;
            background: linear-gradient(135deg, var(--info) 0%, #38bdf8 100%);
            color: white;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            box-shadow: 0 4px 10px rgba(14, 165, 233, 0.3);
        }

        .header-title h1 {
            font-size: 22px;
            font-weight: 700;
            color: var(--text-main);
        }

        .header-title p {
            font-size: 13px;
            color: var(--text-muted);
        }

        .search-box {
            position: relative;
            min-width: 260px;
        }

        .search-box i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 14px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 14px 10px 38px;
            font-size: 13px;
            border: 1.5px solid var(--border-color);
            border-radius: var(--radius-md);
            outline: none;
            transition: all 0.2s;
        }

        .search-box input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        thead {
            background-color: #f8fafc;
            border-bottom: 2px solid var(--border-color);
        }

        th {
            padding: 16px 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--text-muted);
        }

        td {
            padding: 16px 20px;
            font-size: 14px;
            border-bottom: 1px solid var(--border-color);
            vertical-align: middle;
        }

        tbody tr {
            transition: background-color 0.2s;
        }

        tbody tr:hover {
            background-color: #f8fafc;
        }

        .student-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: linear-gradient(135deg, #6366f1 0%, #a855f7 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            box-shadow: 0 2px 6px rgba(99, 102, 241, 0.25);
        }

        .student-name {
            font-weight: 600;
            color: var(--text-main);
        }

        .id-badge {
            background: #e2e8f0;
            color: #475569;
            font-size: 12px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 6px;
        }

        .dept-badge {
            display: inline-block;
            background: #ede9fe;
            color: #6d28d9;
            font-size: 12px;
            font-weight: 500;
            padding: 4px 12px;
            border-radius: 20px;
            border: 1px solid #ddd6fe;
        }

        .card-footer {
            padding: 20px 30px;
            background: #ffffff;
            border-top: 1px solid var(--border-color);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .btn-back {
            background: linear-gradient(135deg, #334155 0%, #1e293b 100%);
            color: white;
            text-decoration: none;
            padding: 10px 22px;
            border-radius: var(--radius-md);
            font-weight: 600;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 10px rgba(30, 41, 59, 0.25);
            transition: all 0.2s ease;
        }

        .btn-back:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(30, 41, 59, 0.35);
            color: white;
        }

        .empty-state {
            text-align: center;
            padding: 50px 20px;
            color: var(--text-muted);
        }

        .empty-state i {
            font-size: 48px;
            color: #cbd5e1;
            margin-bottom: 12px;
        }
    </style>
</head>
<body>

<div class="container">

    <sql:setDataSource
      var="myDatabase"
      driver="com.mysql.cj.jdbc.Driver"
      url="jdbc:mysql://localhost:3306/studentjsp"
      user="root"
      password="Thilsh70$"/>

    <sql:query dataSource="${myDatabase}" var="students">
        SELECT * FROM student ORDER BY id ASC;
    </sql:query>

    <div class="card">
        
        <!-- Card Header -->
        <div class="card-header">
            <div class="header-title">
                <div class="header-icon">
                    <i class="fa-solid fa-address-book"></i>
                </div>
                <div>
                    <h1>Student Directory</h1>
                    <p>Total Registered Students: <strong>${students.rowCount}</strong></p>
                </div>
            </div>
            <div class="search-box">
                <i class="fa-solid fa-search"></i>
                <input type="text" id="filterInput" placeholder="Filter by name, ID or dept..." onkeyup="filterTable()">
            </div>
        </div>

        <!-- Table View -->
        <div class="table-responsive">
            <table id="studentsTable">
                <thead>
                    <tr>
                        <th style="width: 90px; text-align: center;">ID</th>
                        <th>Student Name</th>
                        <th>Department</th>
                        <th>Phone Number</th>
                        <th>Date of Birth</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="row" items="${students.rows}">
                        <tr>
                            <td style="text-align: center;">
                                <span class="id-badge">#${row.id}</span>
                            </td>
                            <td>
                                <div class="student-cell">
                                    <div class="avatar-circle">
                                        ${row.first_name.substring(0,1)}
                                    </div>
                                    <div>
                                        <div class="student-name">${row.first_name} ${row.last_name}</div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="dept-badge">${row.department}</span>
                            </td>
                            <td>
                                <i class="fa-solid fa-phone" style="color: #64748b; margin-right: 6px; font-size: 13px;"></i>
                                ${row.phone_number}
                            </td>
                            <td>
                                <i class="fa-regular fa-calendar" style="color: #64748b; margin-right: 6px; font-size: 13px;"></i>
                                ${row.date_of_birth}
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <c:if test="${empty students.rows}">
                <div class="empty-state">
                    <i class="fa-solid fa-folder-open"></i>
                    <h3>No Student Records Found</h3>
                    <p>Register new students from the dashboard to view them here.</p>
                </div>
            </c:if>
        </div>

        <!-- Card Footer -->
        <div class="card-footer">
            <a href="index.jsp" class="btn-back">
                <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
            </a>
            <div style="font-size: 13px; color: var(--text-muted);">
                Showing <strong>${students.rowCount}</strong> record(s)
            </div>
        </div>

    </div>

</div>

<script>
function filterTable() {
    var input = document.getElementById("filterInput");
    var filter = input.value.toLowerCase();
    var table = document.getElementById("studentsTable");
    var tr = table.getElementsByTagName("tr");

    for (var i = 1; i < tr.length; i++) {
        var rowText = tr[i].textContent || tr[i].innerText;
        if (rowText.toLowerCase().indexOf(filter) > -1) {
            tr[i].style.display = "";
        } else {
            tr[i].style.display = "none";
        }
    }
}
</script>

</body>
</html>