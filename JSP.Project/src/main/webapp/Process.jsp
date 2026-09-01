<%@page import="org.apache.jasper.tagplugins.jstl.core.ForEach"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="myStudent.*,java.util.*,java.io.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Processing Request</title>
<!-- Google Fonts & FontAwesome -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
    .validation-alert-box {
        max-width: 1200px;
        margin: 20px auto;
        background: #fef2f2;
        border: 1px solid #fecaca;
        border-left: 5px solid #ef4444;
        border-radius: 12px;
        padding: 20px 24px;
        font-family: 'Poppins', sans-serif;
        box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
    }
    .validation-title {
        color: #991b1b;
        font-weight: 700;
        font-size: 16px;
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 10px;
    }
    .validation-list {
        margin-left: 28px;
        color: #b91c1c;
        font-size: 14px;
        line-height: 1.6;
    }
</style>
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
	errormsgs.add("First Name is required.");
}
else if(!firstnameString.trim().matches("[A-Za-z]+")) {
	errormsgs.add("First Name must contain only alphabets.");
}

if(lastnameString == null || lastnameString.trim().isEmpty()){
	errormsgs.add("Last Name is required.");
}
else if(!lastnameString.trim().matches("[A-Za-z]+")) {
	errormsgs.add("Last Name must contain only alphabets.");
}

if(departmentString == null || departmentString.trim().isEmpty()){
    errormsgs.add("Department is required.");
}

if(phonenumberString == null || phonenumberString.trim().isEmpty()){
	errormsgs.add("Phone Number is required.");
}
else if(!phonenumberString.trim().matches("[0-9]{10}")) {
	errormsgs.add("Phone Number must contain exactly 10 digits.");
}

if(dateofbirthString == null || dateofbirthString.trim().isEmpty()){
    errormsgs.add("Date of Birth is required.");
}

if(!errormsgs.isEmpty()){%>
    <div class="validation-alert-box">
        <div class="validation-title">
            <i class="fa-solid fa-circle-exclamation"></i> Form Validation Failed:
        </div>
        <ul class="validation-list">
        <% for(String msg : errormsgs){ %>
            <li><%=msg %></li>
        <% } %>
        </ul>
    </div>
	<jsp:include page="index.jsp"></jsp:include>
<%}
else{%>
    <jsp:forward page="insert.jsp"></jsp:forward>
<%} %>
</body>
</html>