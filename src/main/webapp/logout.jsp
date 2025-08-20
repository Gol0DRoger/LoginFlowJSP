 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
<link rel="stylesheet" type="text/css" href="index.css">
</head>
<body>
<%
HttpSession currentsession = request.getSession(false);
if(currentsession != null){
	currentsession.invalidate();
}

	response.sendRedirect("index.jsp");
%>

</body>
</html>