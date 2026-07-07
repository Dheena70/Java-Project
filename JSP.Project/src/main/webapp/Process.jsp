<%@page import="org.apache.jasper.tagplugins.jstl.core.ForEach"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="myStudent.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Process JSP</title>
</head>
<body>
<%
ArrayList<String> errormsgs=new ArrayList<String>();
String firstnameString =request.getParameter("fName");
String lastnameString =request.getParameter("lName");
String departmentString =request.getParameter("dept");
String phonenumberString =request.getParameter("phone");
String dateofbirthString =request.getParameter("dDate");


if(firstnameString == null || firstnameString.trim().isEmpty()){
	errormsgs.add("First Name is Required.");
}
else if(!firstnameString.trim().matches("[A-Za-z]+")) {
	errormsgs.add("First Name should contain only alphabets.");
}

if(lastnameString == null || lastnameString.trim().isEmpty()){
	errormsgs.add("Last Name is Required.");
}
else if(!lastnameString.trim().matches("[A-Za-z]+")) {
	errormsgs.add("Last Name should contain only alphabets.");
}

if(departmentString == null || departmentString.trim().isEmpty()){
    errormsgs.add("Department is Required.");
}

if(phonenumberString == null || phonenumberString.trim().isEmpty()){
	errormsgs.add("Phone Number is Required.");
}
else if(!phonenumberString.trim().matches("[0-9]{10}+")) {
	errormsgs.add("Phone Number should contain only 10 digits.");
}

if(dateofbirthString == null || dateofbirthString.trim().isEmpty()){
    errormsgs.add("Date of Birth is Required.");
}

if(!errormsgs.isEmpty()){%>
	<ul>
	<% for(String x:errormsgs){%>
	<li><%=x %></li>
	<% }%>
	</ul>
	<jsp:include page="index.jsp"></jsp:include>
<%}
else{%>
<jsp:forward page="insert.jsp"></jsp:forward>
<%} %>
</body>
</html>