<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Processing</title>
</head>
<body style="font-family: Arial; text-align: center; padding-top: 50px;">

    <div style="width: 60%; margin: auto; padding: 30px; border: 2px solid red; background-color: #8ef788; border-radius: 5px;">
        <c:choose>
            <c:when test="${deleted}">
                <h2>Record Deleted Successfully!!!</h2>
            </c:when>
            <c:otherwise>
                <h2 style="color: red;">Deletion Failed: Record not found.</h2>
                <c:if test="${not empty errorMessage}"><p><c:out value="${errorMessage}"/></p></c:if>
            </c:otherwise>
        </c:choose>
        <br>
        <a href="home" style="padding: 8px 20px; background: white; border: 1px solid #555; text-decoration: none; color: black; font-weight: bold; border-radius: 4px;">Go Back to Dashboard</a>
    </div>

</body>
</html>
