<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>InsertJSP</title>
</head>
<body>
<sql:setDataSource
var="myDatabase"
driver="com.mysql.cj.jdbc.Driver"
url="jdbc:mysql://localhost:3306/studentjsp"
user="root"
password="Thilsh70$"/>

 <%
  String fName=request.getParameter("fName");
  String lName=request.getParameter("lName");
  String dept=request.getParameter("dept");
  String phNo=request.getParameter("phone");
  String dDate = request.getParameter("dDate");

  SimpleDateFormat sd = new SimpleDateFormat("yyyy-MM-dd");
  java.sql.Date sDate=null;
  
  try{
	  java.util.Date uDate = sd.parse(dDate);
			  sDate=new java.sql.Date(uDate.getTime());
  }
  catch(ParseException pe)
  {
	  pe.printStackTrace();
  }
  %>
  <sql:update dataSource="${myDatabase}" var="n">
    insert into student(first_name,last_name,department,phone_number,date_of_birth) values (?,?,?,?,?)
    
    <sql:param value="<%=fName%>"/>
    <sql:param value="<%=lName%>"/>
    <sql:param value="<%=dept%>"/>
    <sql:param value="<%=phNo%>"/>
    <sql:param value="<%=dDate%>"/>
</sql:update>
<h1>${n} row affected</h1>
<form action="index.jsp"> <input type="submit" value="Go Back"></form>

</body>
</html>