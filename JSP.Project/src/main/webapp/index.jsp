<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management Portal</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --success: #10b981;
            --success-hover: #059669;
            --warning: #f59e0b;
            --warning-hover: #d97706;
            --danger: #ef4444;
            --danger-hover: #dc2626;
            --info: #0ea5e9;
            --info-hover: #0284c7;
            --bg-color: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --shadow-sm: 0 1px 3px rgba(0,0,0,0.06), 0 1px 2px rgba(0,0,0,0.04);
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
            padding: 30px 20px 60px;
        }

        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Top Navigation Header */
        .app-header {
            background: var(--card-bg);
            padding: 24px 32px;
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-md);
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border: 1px solid var(--border-color);
            position: relative;
            overflow: hidden;
        }

        .app-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--info), var(--success));
        }

        .header-title-area {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .header-icon {
            width: 52px;
            height: 52px;
            background: linear-gradient(135deg, #4f46e5 0%, #818cf8 100%);
            color: white;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            box-shadow: 0 4px 10px rgba(79, 70, 229, 0.3);
        }

        .header-text h1 {
            font-size: 24px;
            font-weight: 700;
            color: var(--text-main);
        }

        .header-text p {
            font-size: 13px;
            color: var(--text-muted);
        }

        .header-actions {
            display: flex;
            gap: 12px;
        }

        .btn-view-all {
            background: linear-gradient(135deg, var(--info) 0%, #38bdf8 100%);
            color: white;
            text-decoration: none;
            padding: 12px 24px;
            border-radius: var(--radius-md);
            font-weight: 600;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 12px rgba(14, 165, 233, 0.3);
            transition: all 0.25s ease;
        }

        .btn-view-all:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(14, 165, 233, 0.4);
            color: white;
        }

        /* Layout Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(12, 1fr);
            gap: 24px;
        }

        .col-span-12 { grid-column: span 12; }
        .col-span-7 { grid-column: span 7; }
        .col-span-5 { grid-column: span 5; }

        @media (max-width: 992px) {
            .col-span-7, .col-span-5 {
                grid-column: span 12;
            }
            .app-header {
                flex-direction: column;
                gap: 16px;
                text-align: center;
            }
            .header-title-area {
                flex-direction: column;
            }
        }

        /* Modern Cards */
        .card {
            background: var(--card-bg);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-color);
            overflow: hidden;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .card:hover {
            box-shadow: var(--shadow-lg);
        }

        .card-header {
            padding: 20px 24px;
            display: flex;
            align-items: center;
            gap: 12px;
            border-bottom: 1px solid var(--border-color);
        }

        .card-header-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }

        .card-header h2 {
            font-size: 17px;
            font-weight: 600;
            color: var(--text-main);
        }

        .card-body {
            padding: 24px;
        }

        /* Card Variations */
        .card-insert .card-header-icon {
            background: #dcfce7;
            color: var(--success);
        }
        .card-insert .card-header {
            border-left: 4px solid var(--success);
        }

        .card-update .card-header-icon {
            background: #fef3c7;
            color: var(--warning);
        }
        .card-update .card-header {
            border-left: 4px solid var(--warning);
        }

        .card-delete .card-header-icon {
            background: #fee2e2;
            color: var(--danger);
        }
        .card-delete .card-header {
            border-left: 4px solid var(--danger);
        }

        /* Form Controls */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 16px;
        }

        @media (max-width: 600px) {
            .form-row {
                grid-template-columns: 1fr;
            }
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group.full-width {
            grid-column: span 2;
        }

        .form-label {
            display: block;
            font-size: 13px;
            font-weight: 500;
            color: var(--text-main);
            margin-bottom: 6px;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i {
            position: absolute;
            left: 14px;
            color: var(--text-muted);
            font-size: 14px;
            pointer-events: none;
        }

        .form-control {
            width: 100%;
            padding: 11px 14px 11px 40px;
            font-size: 14px;
            border: 1.5px solid var(--border-color);
            border-radius: var(--radius-md);
            background-color: #fff;
            color: var(--text-main);
            transition: all 0.2s ease;
            outline: none;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
        }

        .form-control:disabled {
            background-color: #f1f5f9;
            color: #94a3b8;
            cursor: not-allowed;
            border-color: #e2e8f0;
        }

        select.form-control {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%2364748b' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 14px center;
            background-size: 16px;
        }

        /* Buttons */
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

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, #6366f1 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(79, 70, 229, 0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, var(--success) 0%, #34d399 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        }
        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
        }

        .btn-warning {
            background: linear-gradient(135deg, var(--warning) 0%, #fbbf24 100%);
            color: #78350f;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.3);
        }
        .btn-warning:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(245, 158, 11, 0.4);
        }

        .btn-danger {
            background: linear-gradient(135deg, var(--danger) 0%, #f87171 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.3);
        }
        .btn-danger:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(239, 68, 68, 0.4);
        }

        .btn-block {
            width: 100%;
        }

        /* Search Bar Row */
        .search-row {
            display: flex;
            gap: 12px;
        }

        .search-row .input-wrapper {
            flex: 1;
        }

        /* Update Table Design inside card */
        .edit-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
            margin-top: 15px;
        }

        .edit-table tr {
            background-color: #f8fafc;
            border-radius: var(--radius-md);
            transition: all 0.2s;
        }

        .edit-table tr.active-edit {
            background-color: #fffbeb;
            box-shadow: 0 0 0 1.5px #fcd34d;
        }

        .edit-table td {
            padding: 10px 14px;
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

        .badge-hint {
            display: inline-block;
            background: #e0e7ff;
            color: var(--primary);
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            margin-bottom: 10px;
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

<sql:query var="idList" dataSource="${myDatabase}">
    SELECT id, first_name, last_name, department FROM student ORDER BY id ASC;
</sql:query>

<div class="dashboard-container">
    
    <!-- Header Card -->
    <header class="app-header">
        <div class="header-title-area">
            <div class="header-icon">
                <i class="fa-solid fa-graduation-cap"></i>
            </div>
            <div class="header-text">
                <h1>Student Management Portal</h1>
                <p>Add, Update, Delete and Browse student records seamlessly</p>
            </div>
        </div>
        <div class="header-actions">
            <a href="select.jsp" class="btn-view-all">
                <i class="fa-solid fa-users"></i> View All Students (${idList.rowCount})
            </a>
        </div>
    </header>

    <!-- Main Grid -->
    <div class="dashboard-grid">
        
        <!-- Left Side: Insert Student Card -->
        <div class="col-span-7">
            <div class="card card-insert">
                <div class="card-header">
                    <div class="card-header-icon">
                        <i class="fa-solid fa-user-plus"></i>
                    </div>
                    <h2>Add New Student Record</h2>
                </div>
                <div class="card-body">
                    <form action="Process.jsp" method="GET">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">First Name</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-user"></i>
                                    <input type="text" name="fName" class="form-control" placeholder="Enter first name" required>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="form-label">Last Name</label>
                                <div class="input-wrapper">
                                    <i class="fa-regular fa-user"></i>
                                    <input type="text" name="lName" class="form-control" placeholder="Enter last name" required>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Department</label>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-building-columns"></i>
                                <select name="dept" class="form-control" required>
                                    <option value="" disabled selected>Select Department</option>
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
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Phone Number</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-phone"></i>
                                    <input type="text" name="phone" class="form-control" placeholder="10-digit mobile number" maxlength="10" required>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="form-label">Date of Birth</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-calendar-days"></i>
                                    <input type="date" name="dDate" class="form-control" required>
                                </div>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-success btn-block" style="margin-top: 10px;">
                            <i class="fa-solid fa-circle-check"></i> Register Student
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Right Side: Delete & Quick Stats -->
        <div class="col-span-5">
            
            <!-- Delete Card -->
            <div class="card card-delete">
                <div class="card-header">
                    <div class="card-header-icon">
                        <i class="fa-solid fa-trash-can"></i>
                    </div>
                    <h2>Delete Student Profile</h2>
                </div>
                <div class="card-body">
                    <p style="font-size: 13px; color: var(--text-muted); margin-bottom: 16px;">
                        Type Name, ID or Dept below to instantly filter and select a student profile to delete.
                    </p>
                    <form action="ConfirmDelete.jsp" method="GET">
                        <div class="form-group">
                            <label class="form-label">Search Student to Delete (ID / Name / Dept)</label>
                            <div style="margin-bottom: 8px;">
                                <input type="text" id="deleteSearchInput" class="form-control" placeholder="🔍 Type Name, ID or Dept to filter..." oninput="filterDropdown('deleteSearchInput', 'deleteSelect')" style="padding: 9px 12px; font-size: 13px;">
                            </div>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-user-xmark"></i>
                                <select name="student_id" id="deleteSelect" class="form-control" required>
                                    <option value="" disabled selected>-- Select Student (ID, Name, Dept) --</option>
                                    <c:forEach var="idRow" items="${idList.rows}">
                                        <option value="${idRow.id}">#${idRow.id} - ${idRow.first_name} ${idRow.last_name} (${idRow.department})</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-danger btn-block">
                            <i class="fa-solid fa-user-xmark"></i> Select Profile for Review
                        </button>
                    </form>
                </div>
            </div>

            <!-- Quick Info Banner -->
            <div class="card" style="margin-top: 24px; background: linear-gradient(135deg, #1e1b4b 0%, #312e81 100%); color: white; border: none;">
                <div class="card-body" style="padding: 22px;">
                    <div style="display: flex; align-items: center; justify-content: space-between;">
                        <div>
                            <div style="font-size: 12px; text-transform: uppercase; letter-spacing: 1px; opacity: 0.8;">Total Enrolled</div>
                            <div style="font-size: 32px; font-weight: 700; margin: 4px 0;">${idList.rowCount}</div>
                            <div style="font-size: 12px; opacity: 0.8;">Active student database records</div>
                        </div>
                        <div style="font-size: 40px; opacity: 0.3;">
                            <i class="fa-solid fa-database"></i>
                        </div>
                    </div>
                </div>
            </div>

        </div>

        <!-- Full Width: Update Student Details Card -->
        <div class="col-span-12">
            <div class="card card-update">
                <div class="card-header">
                    <div class="card-header-icon">
                        <i class="fa-solid fa-user-pen"></i>
                    </div>
                    <h2>Search & Update Student Records</h2>
                </div>
                <div class="card-body">
                    <!-- Search Step -->
                    <form action="index.jsp" method="GET">
                        <label class="form-label">Search Student Detail (ID / Name / Dept)</label>
                        <div style="margin-bottom: 8px;">
                            <input type="text" id="updateSearchInput" class="form-control" placeholder="🔍 Type Name, ID or Dept (e.g. Dheena, Computer Science, 17)..." oninput="filterDropdown('updateSearchInput', 'updateSelect')" style="padding: 9px 12px; font-size: 13px;">
                        </div>
                        <div class="search-row">
                            <div class="input-wrapper">
                                <i class="fa-solid fa-magnifying-glass"></i>
                                <select name="idinput" id="updateSelect" class="form-control">
                                    <option value="">-- Choose Student (ID, Name, Dept) --</option>
                                    <c:forEach var="idRow" items="${idList.rows}">
                                        <option value="${idRow.id}" ${param.idinput == idRow.id ? 'selected' : ''}>#${idRow.id} - ${idRow.first_name} ${idRow.last_name} (${idRow.department})</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary" style="padding: 0 28px;">
                                <i class="fa-solid fa-search"></i> Fetch Details
                            </button>
                        </div>
                    </form>

                    <!-- Edit Form (when ID selected) -->
                    <c:if test="${not empty param.idinput}">
                        <sql:query var="currentStudent" dataSource="${myDatabase}">
                            SELECT * FROM student WHERE id = ?;
                            <sql:param value="${param.idinput}"></sql:param>
                        </sql:query>
                        
                        <div style="margin-top: 25px; padding-top: 20px; border-top: 1px solid var(--border-color);">
                            <span class="badge-hint"><i class="fa-solid fa-lightbulb"></i> Tick the checkbox next to each field you want to modify</span>
                            
                            <form action="Updateprocess.jsp" method="GET" onsubmit="return validateUpdateForm();">
                                <input type="hidden" name="student_id" value="${param.idinput}">
                                
                                <c:forEach var="row" items="${currentStudent.rows}">
                                    <table class="edit-table">
                                        <tr id="row_fn">
                                            <td>
                                                <input type="checkbox" name="myfield" value="first_name" id="chk_fn" class="checkbox-custom" onchange="toggleField('chk_fn', 'in_fn', 'row_fn')">
                                            </td>
                                            <td style="width: 160px; font-weight: 500;">
                                                <label for="chk_fn" style="cursor: pointer;"><i class="fa-solid fa-user" style="color:#64748b; margin-right:6px;"></i> First Name</label>
                                            </td>
                                            <td>
                                                <input type="text" name="first_nameInput" id="in_fn" class="form-control" value="${row.first_name}" disabled>
                                            </td>
                                        </tr>
                                        <tr id="row_ln">
                                            <td>
                                                <input type="checkbox" name="myfield" value="last_name" id="chk_ln" class="checkbox-custom" onchange="toggleField('chk_ln', 'in_ln', 'row_ln')">
                                            </td>
                                            <td style="font-weight: 500;">
                                                <label for="chk_ln" style="cursor: pointer;"><i class="fa-regular fa-user" style="color:#64748b; margin-right:6px;"></i> Last Name</label>
                                            </td>
                                            <td>
                                                <input type="text" name="last_nameInput" id="in_ln" class="form-control" value="${row.last_name}" disabled>
                                            </td>
                                        </tr>
                                        <tr id="row_dp">
                                            <td>
                                                <input type="checkbox" name="myfield" value="department" id="chk_dp" class="checkbox-custom" onchange="toggleField('chk_dp', 'in_dp', 'row_dp')">
                                            </td>
                                            <td style="font-weight: 500;">
                                                <label for="chk_dp" style="cursor: pointer;"><i class="fa-solid fa-building-columns" style="color:#64748b; margin-right:6px;"></i> Department</label>
                                            </td>
                                            <td>
                                                <select name="departmentInput" id="in_dp" class="form-control" disabled>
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
                                        <tr id="row_ph">
                                            <td>
                                                <input type="checkbox" name="myfield" value="phone_number" id="chk_ph" class="checkbox-custom" onchange="toggleField('chk_ph', 'in_ph', 'row_ph')">
                                            </td>
                                            <td style="font-weight: 500;">
                                                <label for="chk_ph" style="cursor: pointer;"><i class="fa-solid fa-phone" style="color:#64748b; margin-right:6px;"></i> Phone Number</label>
                                            </td>
                                            <td>
                                                <input type="text" name="phone_numberInput" id="in_ph" class="form-control" value="${row.phone_number}" disabled>
                                            </td>
                                        </tr>
                                        <tr id="row_db">
                                            <td>
                                                <input type="checkbox" name="myfield" value="date_of_birth" id="chk_db" class="checkbox-custom" onchange="toggleField('chk_db', 'in_db', 'row_db')">
                                            </td>
                                            <td style="font-weight: 500;">
                                                <label for="chk_db" style="cursor: pointer;"><i class="fa-solid fa-calendar" style="color:#64748b; margin-right:6px;"></i> Date of Birth</label>
                                            </td>
                                            <td>
                                                <input type="date" name="date_of_birthInput" id="in_db" class="form-control" value="${row.date_of_birth}" disabled>
                                            </td>
                                        </tr>
                                    </table>

                                    <div style="margin-top: 15px; display: flex; justify-content: flex-end;">
                                        <button type="submit" class="btn btn-warning" style="padding: 12px 30px;">
                                            <i class="fa-solid fa-pen-to-square"></i> Update Selected Fields
                                        </button>
                                    </div>
                                </c:forEach>
                            </form>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>

    </div>
</div>

<script>
function toggleField(checkboxId, inputId, rowId) {
    var checkbox = document.getElementById(checkboxId);
    var inputField = document.getElementById(inputId);
    var row = document.getElementById(rowId);
    
    if(checkbox.checked) {
        inputField.disabled = false;
        inputField.focus();
        inputField.setAttribute("required", "required");
        if(row) row.classList.add("active-edit");
    } else {
        inputField.disabled = true;
        inputField.removeAttribute("required");
        if(row) row.classList.remove("active-edit");
    }
}

function validateUpdateForm() {
    var checkboxes = document.querySelectorAll('input[name="myfield"]');
    var anyChecked = false;
    for(var i = 0; i < checkboxes.length; i++) {
        if(checkboxes[i].checked) { anyChecked = true; break; }
    }
    if(!anyChecked) {
        alert("⚠️ Please check at least one field to modify before submitting.");
        return false;
    }
    return true;
}

function filterDropdown(inputId, selectId) {
    var filter = document.getElementById(inputId).value.toLowerCase().trim();
    var select = document.getElementById(selectId);
    var options = select.options;
    var matchCount = 0;
    var firstMatchIndex = -1;

    for (var i = 0; i < options.length; i++) {
        var opt = options[i];
        if (opt.value === "") {
            opt.hidden = false;
            opt.disabled = false;
            continue;
        }
        var text = opt.text.toLowerCase();
        if (filter === "" || text.indexOf(filter) > -1) {
            opt.hidden = false;
            opt.disabled = false;
            matchCount++;
            if (firstMatchIndex === -1) firstMatchIndex = i;
        } else {
            opt.hidden = true;
            opt.disabled = true;
        }
    }
    if (filter !== "" && matchCount > 0 && firstMatchIndex !== -1) {
        select.selectedIndex = firstMatchIndex;
    }
}
</script>

</body>
</html>