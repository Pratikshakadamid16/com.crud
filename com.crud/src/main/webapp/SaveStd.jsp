<%@page import="com.crud.StdDao, com.crud.StdDao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<jsp:useBean id="u" class="com.crud.Student"></jsp:useBean>
	<jsp:setProperty property="*" name="u"/>
	<%
	
	boolean r= StdDao.saveStd(u);
	
	if(r)
	{
		out.print("Data Inserted Successfully");
	}
	else
	{
		out.print("Data not inserted");
	}
	
	%>
	
	<%@ include file="StudentForm.jsp" %>
</body>
</html>