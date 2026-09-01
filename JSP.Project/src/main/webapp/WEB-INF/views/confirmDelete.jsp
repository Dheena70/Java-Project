<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    .message-err {
        background: #fdecea; border: 1px solid #e53935; color: #a12a23;
        padding: 12px 16px; border-radius: 5px; margin-bottom: 20px;
    }
</style>
</head>
<body>

<div class="review-card">
    <h1>Review Student Profile Before Deletion</h1>

    <c:if test="${not empty errors}">
        <div class="message-err">
            <ul><c:forEach var="e" items="${errors}"><li><c:out value="${e}"/></li></c:forEach></ul>
        </div>
    </c:if>

    <c:if test="${not empty student}">
        <form action="delete" method="POST" onsubmit="return confirm('Are you absolutely sure you want to permanently delete this record?');">
            <input type="hidden" name="csrfToken" value="${csrfToken}">
            <input type="hidden" name="student_id" value="${student.id}">
            <table>
                <tr><td><strong>Student ID:</strong></td><td><c:out value="${student.id}"/></td></tr>
                <tr><td><strong>First Name:</strong></td><td><c:out value="${student.firstName}"/></td></tr>
                <tr><td><strong>Last Name:</strong></td><td><c:out value="${student.lastName}"/></td></tr>
                <tr><td><strong>Department:</strong></td><td><c:out value="${student.department}"/></td></tr>
                <tr><td><strong>Phone Number:</strong></td><td><c:out value="${student.phoneNumber}"/></td></tr>
                <tr><td><strong>Date of Birth:</strong></td><td><c:out value="${student.dateOfBirth}"/></td></tr>
            </table>

            <div style="text-align: right;">
                <a href="home" class="btn-cancel">Cancel</a>
                <input type="submit" value="Confirm Delete" style="background-color: lightcoral; color: white; border-color: darkred;">
            </div>
        </form>
    </c:if>

    <c:if test="${empty student}">
        <div style="text-align: center;"><a href="home" class="btn-cancel">Back to Dashboard</a></div>
    </c:if>
</div>

</body>
</html>
