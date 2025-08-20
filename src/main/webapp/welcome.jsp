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
HttpSession session1 = request.getSession(false);
if(session1 != null && session1.getAttribute("username")!= null){
	String username = (String) session1.getAttribute("username");%>
<div class="cont">
<h1>Welcome, <%= username %>!</h1>
<img class="i1"src="https://media1.giphy.com/media/v1.Y2lkPTc5MGI3NjExOGp1Mjg5bHI4cXZxbmRtbGV3bzNxaW5pZnkzNHJhdDBmMThoM3lpOCZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/XD9o33QG9BoMis7iM4/giphy.gif" alt="Loading..." />
<p>Have a wonderful day,
<br><a href="logout.jsp">LogOut</a></p>
</div>
<%
}
else{
	response.sendRedirect("login.jsp");
}
%>


</body>
</html>