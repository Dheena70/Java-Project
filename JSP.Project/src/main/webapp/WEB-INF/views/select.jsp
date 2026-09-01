<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Details Directory & Dashboard</title>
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
            --warning: #f59e0b;
            --danger: #ef4444;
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
            max-width: 1400px;
        }

        /* Top Hero Header Card */
        .hero-card {
            background: linear-gradient(135deg, #1e1b4b 0%, #312e81 50%, #4338ca 100%);
            border-radius: var(--radius-lg);
            padding: 30px 36px;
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
            top: -50px;
            right: -50px;
            width: 200px;
            height: 200px;
            background: rgba(255,255,255,0.08);
            border-radius: 50%;
            pointer-events: none;
        }

        .hero-left {
            display: flex;
            align-items: center;
            gap: 18px;
            z-index: 1;
        }

        .hero-icon {
            width: 64px;
            height: 64px;
            background: linear-gradient(135deg, #06b6d4 0%, #3b82f6 100%);
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            box-shadow: 0 8px 16px rgba(6, 182, 212, 0.4);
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
            gap: 8px;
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

        /* Stats Cards Row */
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

        /* Main Content Card */
        .main-card {
            background: var(--card-bg);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-xl);
            border: 1px solid var(--border-color);
            overflow: hidden;
        }

        /* Filter & Controls Toolbar */
        .toolbar {
            padding: 20px 28px;
            background: #fafafa;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
        }

        .search-box {
            position: relative;
            flex: 1;
            min-width: 280px;
            max-width: 500px;
        }

        .search-box i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 15px;
        }

        .search-input {
            width: 100%;
            padding: 12px 18px 12px 46px;
            border-radius: 30px;
            border: 1.5px solid var(--border-color);
            background: #ffffff;
            font-size: 14px;
            outline: none;
            transition: all 0.2s ease;
        }

        .search-input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.15);
        }

        .filters-group {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .filter-select {
            padding: 10px 16px;
            border-radius: 20px;
            border: 1.5px solid var(--border-color);
            background: #ffffff;
            font-size: 13px;
            font-weight: 500;
            color: var(--text-main);
            outline: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .filter-select:focus {
            border-color: var(--primary);
        }

        .badge-count {
            background: #eef2ff;
            color: var(--primary);
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        /* Modern Table Styles */
        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .styled-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            text-align: left;
        }

        .styled-table thead th {
            background: #f8fafc;
            color: #475569;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            font-weight: 600;
            padding: 16px 20px;
            border-bottom: 1.5px solid var(--border-color);
            white-space: nowrap;
        }

        .styled-table tbody tr {
            transition: background-color 0.15s ease, transform 0.15s ease;
        }

        .styled-table tbody tr:hover {
            background-color: #f8fafc;
        }

        .styled-table tbody td {
            padding: 16px 20px;
            border-bottom: 1px solid #f1f5f9;
            font-size: 13.5px;
            vertical-align: middle;
            color: #334155;
        }

        /* Avatar and Student Info Cell */
        .student-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 13px;
            color: white;
            flex-shrink: 0;
            text-transform: uppercase;
            box-shadow: var(--shadow-sm);
        }

        .student-name {
            font-weight: 600;
            color: var(--text-main);
            line-height: 1.3;
        }

        .student-id-badge {
            display: inline-block;
            font-size: 11px;
            font-weight: 700;
            background: #f1f5f9;
            color: #475569;
            padding: 2px 8px;
            border-radius: 6px;
            margin-right: 4px;
        }

        .reg-num {
            font-family: monospace;
            font-size: 13px;
            font-weight: 600;
            color: #4338ca;
            background: #e0e7ff;
            padding: 3px 8px;
            border-radius: 6px;
        }

        /* Gender Badges */
        .gender-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .gender-female {
            background: #fce7f3;
            color: #be185d;
        }
        .gender-male {
            background: #e0f2fe;
            color: #0369a1;
        }

        /* Department Badges (Vibrant Palette) */
        .dept-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }

        .dept-cs { background: #ede9fe; color: #6d28d9; }
        .dept-ce { background: #e0e7ff; color: #4338ca; }
        .dept-ca { background: #fae8ff; color: #a21caf; }
        .dept-bio { background: #dcfce7; color: #15803d; }
        .dept-aero { background: #ffedd5; color: #c2410c; }
        .dept-civil { background: #fef3c7; color: #b45309; }
        .dept-mech { background: #e0f2fe; color: #0284c7; }
        .dept-ece { background: #ccfbf1; color: #0f766e; }
        .dept-eee { background: #fee2e2; color: #b91c1c; }
        .dept-petro { background: #f1f5f9; color: #475569; }

        /* CGPA Badges */
        .cgpa-pill {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 10px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 13px;
        }
        .cgpa-top { background: #dcfce7; color: #15803d; border: 1px solid #86efac; }
        .cgpa-high { background: #e0f2fe; color: #0369a1; }
        .cgpa-mid { background: #fef3c7; color: #b45309; }
        .cgpa-low { background: #f1f5f9; color: #64748b; }

        /* Error Banner */
        .message-err {
            background: #fef2f2;
            border-left: 4px solid #ef4444;
            color: #991b1b;
            padding: 16px 20px;
            border-radius: var(--radius-md);
            margin-bottom: 20px;
            box-shadow: var(--shadow-sm);
        }

        /* Empty State */
        .no-results {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-muted);
        }
        .no-results i {
            font-size: 48px;
            margin-bottom: 14px;
            opacity: 0.4;
        }

        @media (max-width: 768px) {
            .hero-card {
                flex-direction: column;
                align-items: flex-start;
            }
            .hero-actions {
                width: 100%;
            }
            .btn-header {
                width: 100%;
                justify-content: center;
            }
            .toolbar {
                flex-direction: column;
                align-items: stretch;
            }
            .search-box {
                max-width: 100%;
            }
        }
    </style>
</head>
<body>

<div class="container">

    <!-- Top Error Alerts -->
    <c:if test="${not empty errors}">
        <div class="message-err">
            <div style="font-weight: 600; margin-bottom: 4px;"><i class="fa-solid fa-triangle-exclamation"></i> Error Occurred</div>
            <ul style="margin-left: 20px;">
                <c:forEach var="e" items="${errors}">
                    <li><c:out value="${e}"/></li>
                </c:forEach>
            </ul>
        </div>
    </c:if>

    <!-- Hero Header -->
    <div class="hero-card">
        <div class="hero-left">
            <div class="hero-icon">
                <i class="fa-solid fa-graduation-cap"></i>
            </div>
            <div class="hero-title">
                <h1>Student Directory & Performance Dashboard</h1>
                <p>Real-time database records with instant multi-criteria search and analytics</p>
            </div>
        </div>
        <div class="hero-actions">
            <a href="home" class="btn-header btn-header-primary">
                <i class="fa-solid fa-arrow-left"></i> Back to Control Center
            </a>
        </div>
    </div>

    <!-- Live Stats Overview -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-info">
                <div class="stat-label">Total Enrolled</div>
                <div class="stat-value" id="statTotal">${students.size()}</div>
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

    <!-- Main Table Card -->
    <div class="main-card">
        
        <!-- Interactive Toolbar -->
        <div class="toolbar">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass"></i>
                <input type="text" id="searchInput" class="search-input" placeholder="Search by name, reg no, department, email, phone..." onkeyup="filterTable()">
            </div>
            <div class="filters-group">
                <select id="genderFilter" class="filter-select" onchange="filterTable()">
                    <option value="">All Genders</option>
                    <option value="Female">👩 Female Only</option>
                    <option value="Male">👨 Male Only</option>
                </select>

                <select id="deptFilter" class="filter-select" onchange="filterTable()">
                    <option value="">All Departments</option>
                    <option value="Computer Science">Computer Science</option>
                    <option value="BioTech">BioTech</option>
                    <option value="Aeronautical">Aeronautical</option>
                    <option value="Civil">Civil</option>
                    <option value="Mechanical">Mechanical</option>
                    <option value="Electrical Communication">Electrical Communication</option>
                    <option value="Electrical and Electronics">Electrical & Electronics</option>
                    <option value="Computer Engineering">Computer Engineering</option>
                    <option value="Computer Application">Computer Application</option>
                    <option value="Petrochemical">Petrochemical</option>
                </select>

                <span class="badge-count" id="matchCounter">Showing ${students.size()} Students</span>
            </div>
        </div>

        <!-- Directory Table -->
        <div class="table-responsive">
            <table class="styled-table" id="studentTable">
                <thead>
                    <tr>
                        <th style="width: 70px;">ID</th>
                        <th>Student Name & Reg No</th>
                        <th>Email Address</th>
                        <th>Gender</th>
                        <th>Department</th>
                        <th style="text-align: center;">CGPA</th>
                        <th>Phone Number</th>
                        <th>Date of Birth</th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <c:forEach var="row" items="${students}">
                        <tr class="student-row" 
                            data-gender="${row.gender}" 
                            data-dept="${row.department}" 
                            data-cgpa="${row.cgpa}">
                            
                            <!-- ID -->
                            <td>
                                <span class="student-id-badge">#<c:out value="${row.id}"/></span>
                            </td>

                            <!-- Name & Reg Number -->
                            <td>
                                <div class="student-cell">
                                    <div class="avatar" style="background: ${row.gender == 'Female' ? 'linear-gradient(135deg, #ec4899, #db2777)' : 'linear-gradient(135deg, #6366f1, #4f46e5)'};">
                                        ${row.firstName.substring(0,1)}
                                    </div>
                                    <div>
                                        <div class="student-name">
                                            <c:out value="${row.firstName}"/> <c:out value="${row.lastName}"/>
                                        </div>
                                        <span class="reg-num"><c:out value="${row.registerNumber}"/></span>
                                    </div>
                                </div>
                            </td>

                            <!-- Email -->
                            <td>
                                <span style="color: #475569; font-size: 13px;">
                                    <i class="fa-regular fa-envelope" style="color: #94a3b8; margin-right: 4px;"></i><c:out value="${row.email}"/>
                                </span>
                            </td>

                            <!-- Gender -->
                            <td>
                                <c:choose>
                                    <c:when test="${row.gender == 'Female'}">
                                        <span class="gender-pill gender-female">
                                            <i class="fa-solid fa-venus"></i> Female
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="gender-pill gender-male">
                                            <i class="fa-solid fa-mars"></i> Male
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <!-- Department -->
                            <td>
                                <c:set var="deptLower" value="${row.department.toLowerCase()}"/>
                                <span class="dept-badge 
                                    ${deptLower.contains('computer science') ? 'dept-cs' : 
                                      deptLower.contains('computer application') ? 'dept-ca' : 
                                      deptLower.contains('computer engineering') ? 'dept-ce' : 
                                      deptLower.contains('biotech') ? 'dept-bio' : 
                                      deptLower.contains('aeronautical') ? 'dept-aero' : 
                                      deptLower.contains('civil') ? 'dept-civil' : 
                                      deptLower.contains('mechanical') ? 'dept-mech' : 
                                      deptLower.contains('communication') ? 'dept-ece' : 
                                      deptLower.contains('petrochemical') ? 'dept-petro' : 'dept-eee'}">
                                    <c:out value="${row.department}"/>
                                </span>
                            </td>

                            <!-- CGPA -->
                            <td style="text-align: center;">
                                <c:choose>
                                    <c:when test="${row.cgpa >= 9.0}">
                                        <span class="cgpa-pill cgpa-top">
                                            <i class="fa-solid fa-star" style="font-size: 10px;"></i> <c:out value="${row.cgpa}"/>
                                        </span>
                                    </c:when>
                                    <c:when test="${row.cgpa >= 8.0}">
                                        <span class="cgpa-pill cgpa-high">
                                            <c:out value="${row.cgpa}"/>
                                        </span>
                                    </c:when>
                                    <c:when test="${row.cgpa >= 7.0}">
                                        <span class="cgpa-pill cgpa-mid">
                                            <c:out value="${row.cgpa}"/>
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="cgpa-pill cgpa-low">
                                            <c:out value="${row.cgpa}"/>
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>

                            <!-- Phone -->
                            <td>
                                <span style="font-size: 13px; color: #475569;">
                                    <i class="fa-solid fa-phone" style="color: #94a3b8; font-size: 11px; margin-right: 4px;"></i><c:out value="${row.phoneNumber}"/>
                                </span>
                            </td>

                            <!-- DOB -->
                            <td>
                                <span style="font-size: 13px; color: #64748b;">
                                    <i class="fa-regular fa-calendar" style="color: #94a3b8; font-size: 12px; margin-right: 4px;"></i><c:out value="${row.dateOfBirth}"/>
                                </span>
                            </td>

                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <!-- No results banner -->
            <div id="noResults" class="no-results" style="display: none;">
                <i class="fa-solid fa-user-slash"></i>
                <h3 style="font-size: 16px; font-weight: 600; color: #334155;">No matching students found</h3>
                <p style="font-size: 13px; margin-top: 4px;">Try searching with different keywords or clear your filters.</p>
            </div>
        </div>

    </div>

</div>

<!-- Client-side Calculation & Instant Filter JS -->
<script>
document.addEventListener("DOMContentLoaded", function() {
    calculateStats();
});

function calculateStats() {
    var rows = document.querySelectorAll(".student-row");
    var total = rows.length;
    var female = 0;
    var male = 0;
    var high = 0;

    rows.forEach(function(r) {
        var g = (r.getAttribute("data-gender") || "").trim().toLowerCase();
        var cgpa = parseFloat(r.getAttribute("data-cgpa")) || 0;
        
        if (g === "female") female++;
        else if (g === "male") male++;

        if (cgpa >= 9.0) high++;
    });

    document.getElementById("statTotal").innerText = total;
    document.getElementById("statFemale").innerText = female;
    document.getElementById("statMale").innerText = male;
    document.getElementById("statHigh").innerText = high;
}

function filterTable() {
    var search = document.getElementById("searchInput").value.toLowerCase().trim();
    var genderFilter = document.getElementById("genderFilter").value.toLowerCase().trim();
    var deptFilter = document.getElementById("deptFilter").value.toLowerCase().trim();
    var rows = document.querySelectorAll(".student-row");
    var matches = 0;

    rows.forEach(function(row) {
        var text = row.innerText.toLowerCase();
        var gender = (row.getAttribute("data-gender") || "").toLowerCase();
        var dept = (row.getAttribute("data-dept") || "").toLowerCase();

        var matchSearch = (search === "" || text.indexOf(search) > -1);
        var matchGender = (genderFilter === "" || gender === genderFilter);
        var matchDept = (deptFilter === "" || dept.indexOf(deptFilter) > -1);

        if (matchSearch && matchGender && matchDept) {
            row.style.display = "";
            matches++;
        } else {
            row.style.display = "none";
        }
    });

    document.getElementById("matchCounter").innerText = "Showing " + matches + " Students";
    document.getElementById("noResults").style.display = matches === 0 ? "block" : "none";
}
</script>

</body>
</html>
