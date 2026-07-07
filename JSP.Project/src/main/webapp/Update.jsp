<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
</head>
<body>
<sql:setDataSource
  var="myDataSource"
  driver="com.mysql.cj.jdbc.Driver"
  url="jdbc:mysql://localhost:3306/studentjsp"
  user="root"
  password="Thilsh70$"
/>
<%-- 1. Fetch all student IDs to populate the dropdown --%>
<sql:query var="idQuery" dataSource="${myDataSource}">
    SELECT id FROM student ORDER BY id ASC;
</sql:query>

	<form action="Update.jsp">
		<h1>Update the Student Details</h1>
		<div class="idinput">
		<label>Student ID: </label>
		<select name="idinput">
			<option value=""></option>
			<c:forEach var="row" items="${idQuery.rows}">
				<option value="${row.id}">${row.id}</option>
			</c:forEach>
		</select>
		<input type="submit" value="search" style="color: white; background-color: purple;">
		</div>
	</form>

	<%-- 2. Only show the editing table if an ID has been searched --%>
	<c:if test="${not empty param.idinput}">
		<sql:query var="student" dataSource="${myDataSource}">
			SELECT * FROM student WHERE id = ?;
			<sql:param value="${param.idinput}"></sql:param>
		</sql:query>
		
		<form action="Updateprocess.jsp">
		<input type="hidden" value="${param.idinput}" name="student_id">
		<table border="1" cellpadding="10">
		<c:forEach var="row" items="${student.rows}">
		
		<tr><td>Edit</td><td><input type="checkbox" name="myfield" value="first_name"></td><td>First Name:</td><td><input type="text" name="first_nameInput" value="${row.first_name}"></td></tr>
		<tr><td>Edit</td><td><input type="checkbox" name="myfield" value="last_name"></td><td>Last Name:</td><td><input type="text" name="last_nameInput" value="${row.last_name}"></td></tr>
		<tr><td>Edit</td><td><input type="checkbox" name="myfield" value="department"></td><td>Department:</td><td><input type="text" name="departmentInput" value="${row.department}"></td></tr>
		<tr><td>Edit</td><td><input type="checkbox" name="myfield" value="phone_number"></td><td>Phone Number:</td><td><input type="text" name="phone_numberInput" value="${row.phone_number}"></td></tr>
		<tr><td>Edit</td><td><input type="checkbox" name="myfield" value="date_of_birth"></td><td>Date of Birth:</td><td><input type="date" name="date_of_birthInput" value="${row.date_of_birth}"></td></tr>
		
		<tr><td colspan="4"><input type="submit" value="update" style="background-color: orange; color: black; cursor: pointer;"></td></tr>
		</c:forEach>
		</table>
		</form>
	</c:if>

	<div class="cancel" style="margin-top: 20px;">
		<form action="index.jsp">
			<input type="submit" value="back" style="color: blue;">
		</form>
	</div>
</body>
</html>