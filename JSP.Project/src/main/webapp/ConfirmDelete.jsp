<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirm Deletion</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #fafafa;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding-top: 50px;
    }
    .review-card {
        width: 100%;
        max-width: 600px;
        background: white;
        border: 1px solid #ccc;
        border-top: 4px solid red;
        padding: 30px;
        border-radius: 5px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
    }
    h1 {
        font-size: 22px;
        color: #333;
        margin-bottom: 20px;
        text-align: center;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
    }
    td {
        padding: 12px;
        border-bottom: 1px solid #eee;
    }
    input[type="submit"], .btn-cancel {
        padding: 10px 20px;
        font-weight: bold;
        cursor: pointer;
        border-radius: 4px;
        border: 1px solid #555;
        text-decoration: none;
        font-size: 14px;
        display: inline-block;
    }
    .btn-cancel {
        background-color: #e0e0e0;
        color: black;
        margin-right: 15px;
    }
</style>
</head>
<body>

<div class="review-card">
    <h1>Review Student Profile Before Deletion</h1>

    <sql:setDataSource var="myDatabase" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/studentjsp" user="root" password="Thilsh70$"/>
    
    <sql:query var="deleteQuery" dataSource="${myDatabase}">
        SELECT * FROM student WHERE id = ?;
        <sql:param value="${param.student_id}"></sql:param>
    </sql:query>

    <form action="Delete.jsp" method="GET" onsubmit="return confirm('Are you absolutely sure you want to permanently delete this record?');">
        <input type="hidden" name="student_id" value="${param.student_id}">
        <table>
            <c:forEach var="row" items="${deleteQuery.rows}">
                <tr><td><strong>Student ID:</strong></td><td>${row.id}</td></tr>
                <tr><td><strong>First Name:</strong></td><td>${row.first_name}</td></tr>
                <tr><td><strong>Last Name:</strong></td><td>${row.last_name}</td></tr>
                <tr><td><strong>Department:</strong></td><td>${row.department}</td></tr>
                <tr><td><strong>Phone Number:</strong></td><td>${row.phone_number}</td></tr>
                <tr><td><strong>Date of Birth:</strong></td><td>${row.date_of_birth}</td></tr>
            </c:forEach>
        </table>
        
        <div style="text-align: right;">
            <a href="index.jsp" class="btn-cancel">Cancel</a>
            <input type="submit" value="Confirm Delete" style="background-color: lightcoral; color: white; border-color: darkred;">
        </div>
    </form>
</div>

</body>
</html>