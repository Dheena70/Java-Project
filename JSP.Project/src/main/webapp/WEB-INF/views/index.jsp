<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management & Control Center</title>
    <!-- Google Fonts & FontAwesome -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --secondary: #06b6d4;
            --accent: #8b5cf6;
            --success: #10b981;
            --success-hover: #059669;
            --warning: #f59e0b;
            --danger: #ef4444;
            --danger-hover: #dc2626;
            --bg-gradient: linear-gradient(135deg, #f0f4f8 0%, #e2e8f0 100%);
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --shadow-sm: 0 1px 2px 0 rgba(0,0,0,0.05);
            --shadow-md: 0 4px 12px -2px rgba(0,0,0,0.08), 0 2px 6px -1px rgba(0,0,0,0.04);
            --shadow-xl: 0 20px 25px -5px rgba(0,0,0,0.1), 0 10px 10px -5px rgba(0,0,0,0.04);
            --radius-md: 12px;
            --radius-lg: 20px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: var(--bg-gradient);
            color: var(--text-main);
            min-height: 100vh;
            padding: 30px 20px 60px;
            display: flex;
            justify-content: center;
        }

        .container {
            width: 100%;
            max-width: 1350px;
        }

        /* Hero Header */
        .hero-card {
            background: linear-gradient(135deg, #1e1b4b 0%, #312e81 50%, #4338ca 100%);
            border-radius: var(--radius-lg);
            padding: 32px 40px;
            color: white;
            box-shadow: var(--shadow-xl);
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 20px;
            position: relative;
            overflow: hidden;
        }

        .hero-card::before {
            content: '';
            position: absolute;
            top: -60px;
            right: -60px;
            width: 220px;
            height: 220px;
            background: rgba(255,255,255,0.08);
            border-radius: 50%;
            pointer-events: none;
        }

        .hero-left {
            display: flex;
            align-items: center;
            gap: 20px;
            z-index: 1;
        }

        .hero-icon {
            width: 68px;
            height: 68px;
            background: linear-gradient(135deg, #06b6d4 0%, #3b82f6 100%);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            box-shadow: 0 8px 20px rgba(6, 182, 212, 0.4);
        }

        .hero-title h1 {
            font-size: 26px;
            font-weight: 700;
            letter-spacing: -0.5px;
        }

        .hero-title p {
            font-size: 14px;
            opacity: 0.85;
            margin-top: 4px;
        }

        .hero-actions {
            display: flex;
            gap: 12px;
            z-index: 1;
        }

        .btn-header {
            padding: 12px 24px;
            border-radius: var(--radius-md);
            font-weight: 600;
            font-size: 14px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.2s ease;
            cursor: pointer;
            border: none;
        }

        .btn-header-primary {
            background: #ffffff;
            color: #1e1b4b;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }
        .btn-header-primary:hover {
            background: #f8fafc;
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.2);
        }

        /* Stats Row */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 18px;
            margin-bottom: 24px;
        }

        .stat-card {
            background: var(--card-bg);
            border-radius: var(--radius-md);
            padding: 20px 24px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            justify-content: space-between;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow-xl);
        }

        .stat-info .stat-label {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            font-weight: 600;
            color: var(--text-muted);
        }

        .stat-info .stat-value {
            font-size: 26px;
            font-weight: 700;
            color: var(--text-main);
            margin-top: 4px;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .stat-icon-blue { background: #e0f2fe; color: #0284c7; }
        .stat-icon-pink { background: #fce7f3; color: #db2777; }
        .stat-icon-purple { background: #f3e8ff; color: #9333ea; }
        .stat-icon-green { background: #dcfce7; color: #16a34a; }

        /* Notification Alerts */
        .alert-box {
            padding: 16px 20px;
            border-radius: var(--radius-md);
            margin-bottom: 24px;
            display: flex;
            align-items: flex-start;
            gap: 12px;
            box-shadow: var(--shadow-sm);
        }

        .alert-success {
            background: #ecfdf5;
            border-left: 4px solid var(--success);
            color: #065f46;
        }

        .alert-error {
            background: #fef2f2;
            border-left: 4px solid var(--danger);
            color: #991b1b;
        }

        /* Dashboard Layout Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(12, 1fr);
            gap: 24px;
        }

        .col-span-7 { grid-column: span 7; }
        .col-span-5 { grid-column: span 5; }
        .col-span-12 { grid-column: span 12; }

        @media (max-width: 1024px) {
            .col-span-7, .col-span-5 {
                grid-column: span 12;
            }
        }

        /* Modern Action Cards */
        .card {
            background: var(--card-bg);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-color);
            overflow: hidden;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .card:hover {
            box-shadow: var(--shadow-xl);
        }

        .card-header {
            padding: 22px 28px;
            display: flex;
            align-items: center;
            gap: 14px;
            border-bottom: 1px solid var(--border-color);
        }

        .card-header-icon {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .card-header h2 {
            font-size: 18px;
            font-weight: 700;
            color: var(--text-main);
        }

        .card-body {
            padding: 28px;
        }

        /* Variations */
        .card-insert .card-header-icon { background: #dcfce7; color: var(--success); }
        .card-insert .card-header { border-left: 4px solid var(--success); }

        .card-update .card-header-icon { background: #fef3c7; color: var(--warning); }
        .card-update .card-header { border-left: 4px solid var(--warning); }

        .card-delete .card-header-icon { background: #fee2e2; color: var(--danger); }
        .card-delete .card-header { border-left: 4px solid var(--danger); }

        .card-directory .card-header-icon { background: #e0f2fe; color: #0284c7; }
        .card-directory .card-header { border-left: 4px solid #0284c7; }

        /* Form Controls */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group.full-width {
            grid-column: span 2;
        }

        @media (max-width: 640px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            .form-group.full-width {
                grid-column: span 1;
            }
        }

        .form-label {
            display: block;
            font-size: 12.5px;
            font-weight: 600;
            color: #334155;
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
            color: #94a3b8;
            font-size: 14px;
            pointer-events: none;
        }

        .form-control {
            width: 100%;
            padding: 11px 14px 11px 40px;
            border-radius: var(--radius-md);
            border: 1.5px solid var(--border-color);
            background: #ffffff;
            color: var(--text-main);
            font-size: 13.5px;
            outline: none;
            transition: all 0.2s ease;
        }

        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
        }

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml;charset=US-ASCII,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20width%3D%22292.4%22%20height%3D%22292.4%22%3E%3Cpath%20fill%3D%22%2394a3b8%22%20d%3D%22M287%2069.4a17.6%2017.6%200%200%200-13-5.4H18.4c-5%200-9.3%201.8-12.9%205.4A17.6%2017.6%200%200%200%200%2082.2c0%205%201.8%209.3%205.4%2012.9l128%20127.9c3.6%203.6%207.8%205.4%2012.8%205.4s9.2-1.8%2012.8-5.4L287%2095c3.5-3.5%205.4-7.8%205.4-12.8%200-5-1.9-9.2-5.5-12.8z%22%2F%3E%3C%2Fsvg%3E");
            background-repeat: no-repeat;
            background-position: right 14px center;
            background-size: 10px;
            cursor: pointer;
        }

        /* Buttons */
        .btn {
            padding: 12px 24px;
            border-radius: var(--radius-md);
            font-weight: 600;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            border: none;
            transition: all 0.2s ease;
            text-decoration: none;
        }

        .btn-block {
            width: 100%;
        }

        .btn-success {
            background: linear-gradient(135deg, var(--success) 0%, #059669 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
        }
        .btn-success:hover {
            background: linear-gradient(135deg, #059669 0%, #047857 100%);
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, #4338ca 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(79, 70, 229, 0.4);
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

        .btn-warning {
            background: linear-gradient(135deg, var(--warning) 0%, #d97706 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.3);
        }
        .btn-warning:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(245, 158, 11, 0.4);
        }

        /* Search Layout Row */
        .search-action-row {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        /* Search Filter Live Input */
        .search-filter-input {
            width: 100%;
            padding: 11px 16px 11px 40px;
            border-radius: var(--radius-md);
            border: 1.5px solid var(--border-color);
            background: #ffffff;
            font-size: 13.5px;
            outline: none;
            transition: all 0.2s ease;
        }
        .search-filter-input:focus {
            border-color: var(--warning);
            box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
        }

        /* Update Fields Table */
        .update-table-container {
            margin-top: 24px;
            border: 1px solid var(--border-color);
            border-radius: var(--radius-md);
            overflow: hidden;
            background: #f8fafc;
        }

        .update-table {
            width: 100%;
            border-collapse: collapse;
        }

        .update-table th {
            background: #f1f5f9;
            padding: 14px 18px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            color: #475569;
            font-weight: 600;
            border-bottom: 1px solid var(--border-color);
        }

        .update-table td {
            padding: 12px 18px;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            background: #ffffff;
        }

        .update-table tr.active-edit td {
            background: #fefce8;
        }

        .custom-checkbox {
            width: 20px;
            height: 20px;
            accent-color: var(--primary);
            cursor: pointer;
        }

        .badge-hint {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #fef3c7;
            color: #b45309;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 8px;
            margin-bottom: 16px;
        }
    </style>
</head>
<body>

<div class="container">

    <!-- Notification Messages -->
    <c:if test="${not empty message}">
        <div class="alert-box alert-success">
            <i class="fa-solid fa-circle-check" style="font-size: 20px; margin-top: 2px;"></i>
            <div>
                <strong style="font-size: 14px;">Success!</strong>
                <div style="font-size: 13.5px; margin-top: 2px;"><c:out value="${message}"/></div>
            </div>
        </div>
    </c:if>

    <c:if test="${not empty errors}">
        <div class="alert-box alert-error">
            <i class="fa-solid fa-triangle-exclamation" style="font-size: 20px; margin-top: 2px;"></i>
            <div>
                <strong style="font-size: 14px;">Please correct the following:</strong>
                <ul style="margin-left: 18px; margin-top: 4px; font-size: 13px;">
                    <c:forEach var="e" items="${errors}">
                        <li><c:out value="${e}"/></li>
                    </c:forEach>
                </ul>
            </div>
        </div>
    </c:if>

    <!-- Top Hero Header -->
    <div class="hero-card">
        <div class="hero-left">
            <div class="hero-icon">
                <i class="fa-solid fa-graduation-cap"></i>
            </div>
            <div class="hero-title">
                <h1>Student Management & Control Center</h1>
                <p>Register new students, update profiles, search records or review database directory</p>
            </div>
        </div>
        <div class="hero-actions">
            <a href="select" class="btn-header btn-header-primary">
                <i class="fa-solid fa-table-list"></i> View All Students (${studentList.size()})
            </a>
        </div>
    </div>

    <!-- Stats Row -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-info">
                <div class="stat-label">Total Enrolled</div>
                <div class="stat-value" id="statTotal">${studentList.size()}</div>
            </div>
            <div class="stat-icon stat-icon-blue">
                <i class="fa-solid fa-users"></i>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-info">
                <div class="stat-label">Female Students</div>
                <div class="stat-value" id="statFemale">0</div>
            </div>
            <div class="stat-icon stat-icon-pink">
                <i class="fa-solid fa-person-dress"></i>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-info">
                <div class="stat-label">Male Students</div>
                <div class="stat-value" id="statMale">0</div>
            </div>
            <div class="stat-icon stat-icon-purple">
                <i class="fa-solid fa-person"></i>
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-info">
                <div class="stat-label">High Achievers (&ge;9.0)</div>
                <div class="stat-value" id="statHigh">0</div>
            </div>
            <div class="stat-icon stat-icon-green">
                <i class="fa-solid fa-award"></i>
            </div>
        </div>
    </div>

    <!-- Main Grid -->
    <div class="dashboard-grid">

        <!-- Left Column (7 cols): Insert Student Form -->
        <div class="col-span-7">
            <div class="card card-insert">
                <div class="card-header">
                    <div class="card-header-icon">
                        <i class="fa-solid fa-user-plus"></i>
                    </div>
                    <h2>Register New Student</h2>
                </div>
                <div class="card-body">
                    <form action="insert" method="POST">
                        <input type="hidden" name="csrfToken" value="${csrfToken}">
                        
                        <div class="form-grid">
                            <!-- First Name -->
                            <div class="form-group">
                                <label class="form-label">First Name</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-user"></i>
                                    <input type="text" name="fName" class="form-control" placeholder="e.g. Dheena" required>
                                </div>
                            </div>

                            <!-- Last Name -->
                            <div class="form-group">
                                <label class="form-label">Last Name</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-user"></i>
                                    <input type="text" name="lName" class="form-control" placeholder="e.g. Dhayalan" required>
                                </div>
                            </div>

                            <!-- Register Number -->
                            <div class="form-group">
                                <label class="form-label">Register Number</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-id-card"></i>
                                    <input type="text" name="regNum" class="form-control" placeholder="e.g. 713622104011" required>
                                </div>
                            </div>

                            <!-- Email -->
                            <div class="form-group">
                                <label class="form-label">Email Address</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-envelope"></i>
                                    <input type="email" name="email" class="form-control" placeholder="example@gmail.com" required>
                                </div>
                            </div>

                            <!-- Gender -->
                            <div class="form-group">
                                <label class="form-label">Gender</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-venus-mars"></i>
                                    <select name="gender" class="form-control" required>
                                        <option value="" disabled selected>-- Select Gender --</option>
                                        <option value="Male">👨 Male</option>
                                        <option value="Female">👩 Female</option>
                                    </select>
                                </div>
                            </div>

                            <!-- Department -->
                            <div class="form-group">
                                <label class="form-label">Department</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-building-columns"></i>
                                    <select name="dept" class="form-control" required>
                                        <option value="" disabled selected>-- Select Department --</option>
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

                            <!-- CGPA -->
                            <div class="form-group">
                                <label class="form-label">CGPA (0.00 - 10.00)</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-award"></i>
                                    <input type="text" name="cgpa" class="form-control" placeholder="e.g. 8.75" required>
                                </div>
                            </div>

                            <!-- Phone -->
                            <div class="form-group">
                                <label class="form-label">Phone Number (10 Digits)</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-phone"></i>
                                    <input type="text" name="phone" class="form-control" placeholder="e.g. 9840123456" required>
                                </div>
                            </div>

                            <!-- Date of Birth -->
                            <div class="form-group full-width">
                                <label class="form-label">Date of Birth</label>
                                <div class="input-wrapper">
                                    <i class="fa-regular fa-calendar-days"></i>
                                    <input type="date" name="dDate" class="form-control" required>
                                </div>
                            </div>
                        </div>

                        <div style="margin-top: 10px;">
                            <button type="submit" class="btn btn-success btn-block">
                                <i class="fa-solid fa-plus-circle"></i> Save Student Profile
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Right Column (5 cols): Delete Card + Directory Card -->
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
                        Type Name, ID or Department to filter and choose a student to remove.
                    </p>
                    <form action="deleteConfirm" method="GET">
                        <div class="form-group">
                            <label class="form-label">Search Student to Delete</label>
                            <div style="margin-bottom: 10px;">
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-magnifying-glass"></i>
                                    <input type="text" id="deleteSearchInput" class="form-control" placeholder="Type Name, ID or Dept to filter..." oninput="filterDropdown('deleteSearchInput', 'deleteSelect')">
                                </div>
                            </div>
                            <div class="input-wrapper">
                                <i class="fa-solid fa-user-xmark"></i>
                                <select name="student_id" id="deleteSelect" class="form-control" required>
                                    <option value="" disabled selected>-- Select from filtered students --</option>
                                    <c:forEach var="st" items="${studentList}">
                                        <option value="${st.id}">#${st.id} - ${st.firstName} ${st.lastName} (${st.department})</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-danger btn-block">
                            <i class="fa-solid fa-user-slash"></i> Review & Delete Profile
                        </button>
                    </form>
                </div>
            </div>

            <!-- View Directory Card -->
            <div class="card card-directory" style="margin-top: 24px;">
                <div class="card-header">
                    <div class="card-header-icon">
                        <i class="fa-solid fa-users-viewfinder"></i>
                    </div>
                    <h2>Explore Student Directory</h2>
                </div>
                <div class="card-body">
                    <p style="font-size: 13px; color: var(--text-muted); margin-bottom: 16px;">
                        Browse all ${studentList.size()} student records with multi-filters, avatars, and analytics.
                    </p>
                    <a href="select" class="btn btn-primary btn-block">
                        <i class="fa-solid fa-arrow-up-right-from-square"></i> Open Full Directory Table
                    </a>
                </div>
            </div>

        </div>

        <!-- Full Width (12 cols): Update Student Details Card -->
        <div class="col-span-12" id="updateSection">
            <div class="card card-update">
                <div class="card-header">
                    <div class="card-header-icon">
                        <i class="fa-solid fa-user-pen"></i>
                    </div>
                    <h2>Search & Update Student Records</h2>
                </div>
                <div class="card-body">
                    <!-- Search Step -->
                    <form action="home" method="GET">
                        <label class="form-label">Search Student Detail (ID / Name / Department)</label>
                        <div style="margin-bottom: 10px;">
                            <div class="input-wrapper">
                                <i class="fa-solid fa-magnifying-glass"></i>
                                <input type="text" id="updateSearchInput" class="form-control" placeholder="Type Name, ID or Dept (e.g. Dheena, Computer Science, 17)..." oninput="filterDropdown('updateSearchInput', 'updateSelect')">
                            </div>
                        </div>
                        <div class="search-action-row">
                            <div class="input-wrapper" style="flex: 1;">
                                <i class="fa-solid fa-id-badge"></i>
                                <select name="idinput" id="updateSelect" class="form-control">
                                    <option value="">-- Choose Student (ID, Name, Dept) --</option>
                                    <c:forEach var="st" items="${studentList}">
                                        <option value="${st.id}" ${selectedId == st.id ? 'selected' : ''}>#${st.id} - ${st.firstName} ${st.lastName} (${st.department})</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-warning" style="padding: 0 28px;">
                                <i class="fa-solid fa-search"></i> Fetch Details
                            </button>
                        </div>
                    </form>

                    <!-- Edit Form (when ID is selected) -->
                    <c:if test="${not empty currentStudent}">
                        <div style="margin-top: 28px; padding-top: 24px; border-top: 1px solid var(--border-color);">
                            <span class="badge-hint">
                                <i class="fa-solid fa-lightbulb"></i> Tick the checkbox next to each field you want to modify
                            </span>

                            <form action="updateProcess" method="POST" onsubmit="return validateUpdateForm();">
                                <input type="hidden" name="csrfToken" value="${csrfToken}">
                                <input type="hidden" name="student_id" value="${selectedId}">
                                <c:set var="row" value="${currentStudent}"/>

                                <div class="update-table-container">
                                    <table class="update-table">
                                        <thead>
                                            <tr>
                                                <th style="width: 60px; text-align: center;">Edit</th>
                                                <th style="width: 200px;">Field Name</th>
                                                <th>Current / New Value</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <!-- First Name -->
                                            <tr id="row_fn">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="first_name" id="chk_fn" class="custom-checkbox" onchange="toggleField('chk_fn', 'in_fn', 'row_fn')">
                                                </td>
                                                <td><label for="chk_fn" style="font-weight: 600; cursor: pointer;">First Name</label></td>
                                                <td><input type="text" name="first_nameInput" id="in_fn" class="form-control" value="${row.firstName}" disabled></td>
                                            </tr>

                                            <!-- Last Name -->
                                            <tr id="row_ln">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="last_name" id="chk_ln" class="custom-checkbox" onchange="toggleField('chk_ln', 'in_ln', 'row_ln')">
                                                </td>
                                                <td><label for="chk_ln" style="font-weight: 600; cursor: pointer;">Last Name</label></td>
                                                <td><input type="text" name="last_nameInput" id="in_ln" class="form-control" value="${row.lastName}" disabled></td>
                                            </tr>

                                            <!-- Register Number -->
                                            <tr id="row_reg">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="register_number" id="chk_reg" class="custom-checkbox" onchange="toggleField('chk_reg', 'in_reg', 'row_reg')">
                                                </td>
                                                <td><label for="chk_reg" style="font-weight: 600; cursor: pointer;">Register Number</label></td>
                                                <td><input type="text" name="register_numberInput" id="in_reg" class="form-control" value="${row.registerNumber}" disabled></td>
                                            </tr>

                                            <!-- Email -->
                                            <tr id="row_em">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="email" id="chk_em" class="custom-checkbox" onchange="toggleField('chk_em', 'in_em', 'row_em')">
                                                </td>
                                                <td><label for="chk_em" style="font-weight: 600; cursor: pointer;">Email Address</label></td>
                                                <td><input type="email" name="emailInput" id="in_em" class="form-control" value="${row.email}" disabled></td>
                                            </tr>

                                            <!-- Gender -->
                                            <tr id="row_gd">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="gender" id="chk_gd" class="custom-checkbox" onchange="toggleField('chk_gd', 'in_gd', 'row_gd')">
                                                </td>
                                                <td><label for="chk_gd" style="font-weight: 600; cursor: pointer;">Gender</label></td>
                                                <td>
                                                    <select name="genderInput" id="in_gd" class="form-control" disabled>
                                                        <option value="${row.gender}"><c:out value="${row.gender}"/> (Current)</option>
                                                        <option value="Male">👨 Male</option>
                                                        <option value="Female">👩 Female</option>
                                                    </select>
                                                </td>
                                            </tr>

                                            <!-- Department -->
                                            <tr id="row_dp">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="department" id="chk_dp" class="custom-checkbox" onchange="toggleField('chk_dp', 'in_dp', 'row_dp')">
                                                </td>
                                                <td><label for="chk_dp" style="font-weight: 600; cursor: pointer;">Department</label></td>
                                                <td>
                                                    <select name="departmentInput" id="in_dp" class="form-control" disabled>
                                                        <option value="${row.department}"><c:out value="${row.department}"/> (Current)</option>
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

                                            <!-- CGPA -->
                                            <tr id="row_cg">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="cgpa" id="chk_cg" class="custom-checkbox" onchange="toggleField('chk_cg', 'in_cg', 'row_cg')">
                                                </td>
                                                <td><label for="chk_cg" style="font-weight: 600; cursor: pointer;">CGPA</label></td>
                                                <td><input type="text" name="cgpaInput" id="in_cg" class="form-control" value="${row.cgpa}" disabled></td>
                                            </tr>

                                            <!-- Phone -->
                                            <tr id="row_ph">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="phone_number" id="chk_ph" class="custom-checkbox" onchange="toggleField('chk_ph', 'in_ph', 'row_ph')">
                                                </td>
                                                <td><label for="chk_ph" style="font-weight: 600; cursor: pointer;">Phone Number</label></td>
                                                <td><input type="text" name="phone_numberInput" id="in_ph" class="form-control" value="${row.phoneNumber}" disabled></td>
                                            </tr>

                                            <!-- DOB -->
                                            <tr id="row_db">
                                                <td style="text-align: center;">
                                                    <input type="checkbox" name="myfield" value="date_of_birth" id="chk_db" class="custom-checkbox" onchange="toggleField('chk_db', 'in_db', 'row_db')">
                                                </td>
                                                <td><label for="chk_db" style="font-weight: 600; cursor: pointer;">Date of Birth</label></td>
                                                <td><input type="date" name="date_of_birthInput" id="in_db" class="form-control" value="${row.dateOfBirth}" disabled></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>

                                <div style="margin-top: 20px; display: flex; justify-content: flex-end;">
                                    <button type="submit" class="btn btn-warning" style="padding: 12px 32px;">
                                        <i class="fa-solid fa-check"></i> Save Modified Changes
                                    </button>
                                </div>
                            </form>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>

    </div>

</div>

<!-- Scripts -->
<script>
document.addEventListener("DOMContentLoaded", function() {
    calculateStats();
});

function calculateStats() {
    var select = document.getElementById("updateSelect");
    if (!select) return;
    
    var options = select.options;
    var total = 0;
    var female = 0;
    var male = 0;
    var high = 0;

    for (var i = 0; i < options.length; i++) {
        if (options[i].value === "") continue;
        total++;
    }

    // Dynamic stats from server count
    document.getElementById("statTotal").innerText = "${studentList.size()}";
    
    // Female / Male distribution estimation or live scan
    <c:set var="femCount" value="0"/>
    <c:set var="maleCount" value="0"/>
    <c:set var="hiCount" value="0"/>
    <c:forEach var="s" items="${studentList}">
        <c:if test="${s.gender == 'Female'}"><c:set var="femCount" value="${femCount + 1}"/></c:if>
        <c:if test="${s.gender == 'Male'}"><c:set var="maleCount" value="${maleCount + 1}"/></c:if>
        <c:if test="${s.cgpa >= 9.0}"><c:set var="hiCount" value="${hiCount + 1}"/></c:if>
    </c:forEach>
    
    document.getElementById("statFemale").innerText = "${femCount}";
    document.getElementById("statMale").innerText = "${maleCount}";
    document.getElementById("statHigh").innerText = "${hiCount}";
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

function toggleField(checkboxId, inputId, rowId) {
    var checkbox = document.getElementById(checkboxId);
    var inputField = document.getElementById(inputId);
    var row = document.getElementById(rowId);

    if (checkbox.checked) {
        inputField.disabled = false;
        inputField.focus();
        inputField.setAttribute("required", "required");
        if (row) row.classList.add("active-edit");
    } else {
        inputField.disabled = true;
        inputField.removeAttribute("required");
        if (row) row.classList.remove("active-edit");
    }
}

function validateUpdateForm() {
    var checkboxes = document.querySelectorAll('input[name="myfield"]');
    var anyChecked = false;
    for (var i = 0; i < checkboxes.length; i++) {
        if (checkboxes[i].checked) { anyChecked = true; break; }
    }
    if (!anyChecked) {
        alert("⚠️ Please check at least one field to modify before saving.");
        return false;
    }
    return true;
}
</script>

</body>
</html>
