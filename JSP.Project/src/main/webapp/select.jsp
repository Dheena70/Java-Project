<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details Table</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        padding: 30px;
        background-color: #fafafa;
        display: flex;
        flex-direction: column;
        align-items: center; /* Centers the inner container on the page */
        width: 100%;
    }

    /* Outer wrapper that stretches across 95% of your full screen */
    .table-container {
        width: 100%;
        max-width: 95%; 
        background: #fff;
        padding: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
    }

    h1 {
        margin-bottom: 20px;
        color: #333;
        font-size: 26px;
    }

    /* 🛠️ THE FIXED TABLE: Spreads columns evenly to 100% full screen real estate */
    table {
        width: 100%; 
        border-collapse: collapse;
        margin-bottom: 20px;
    }

    th, td {
        border: 1px solid #ccc;
        text-align: center;
        padding: 12px 10px; /* Roomy padding to prevent numbers/names from looking squished */
        font-size: 15px;
    }

    th {
        font-weight: bold;
        background-color: #f4f4f4;
        color: #333;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9; /* Soft alternate row colors */
    }

    tr:hover {
        background-color: #f1f5f9; /* Highlight row on hover */
    }

    .btn-back {
        padding: 8px 20px;
        background-color: #e0e0e0;
        text-decoration: none;
        color: black;
        font-weight: bold;
        border-radius: 4px;
        border: 1px solid #555;
        cursor: pointer;
        font-size: 14px;
        display: inline-block;
    }

    .btn-back:hover {
        background-color: #d4d4d4;
    }
</style>
</head>
<body>

<div class="table-container">

    <h1>Student Details</h1>

    <sql:setDataSource
      var="myDatabase"
      driver="com.mysql.cj.jdbc.Driver"
      url="jdbc:mysql://localhost:3306/studentjsp"
      user="root"
      password="Thilsh70$"/>

    <sql:query dataSource="${myDatabase}" var="students">
        SELECT * FROM student;
    </sql:query>

    <table>
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Department</th>
            <th>Phone Number</th>
            <th>Date of Birth</th>
        </tr>

        <c:forEach var="row" items="${students.rows}">
            <tr>
                <td>${row.id}</td>
                <td>${row.first_name}</td>
                <td>${row.last_name}</td>
                <td>${row.department}</td>
                <td>${row.phone_number}</td>
                <td>${row.date_of_birth}</td>
            </tr>
        </c:forEach>
    </table>

    <form action="index.jsp" method="GET">
        <input type="submit" value="Go Back" class="btn-back">
    </form>

</div>

</body>
</html>