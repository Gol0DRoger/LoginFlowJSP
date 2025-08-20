<%
    HttpSession session1 = request.getSession(false);
    if (session1 != null && session1.getAttribute("username") != null) {
        // Already logged in -> auto redirect
        response.sendRedirect("welcome.jsp");
        return;
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="cont">
<h2 style="color:white;">Login</h2>
<form action="LoginServlet" method="post">
<label for="username">Username:</label>
<input type="text" id="username" name="username" required><br>
<label for="password" >Password:</label>
<input type="password" id="password" name="password"><br>
<button type="submit">Login</button>
</form>
<p><a href="index.jsp">Back To Home</a></p>
<% String error = request.getParameter("error"); 
if(error!= null && error.equals("1")){ %>

	<p style="color:red;">Invalid username or password. Please try again.</p><% 
}

%>

 <% String rs = request.getParameter("registration");
            if (rs != null && rs.equals("success")) { %>
                <p style="color: green;">Your Registration is Successful. Please Login.</p>
 <% } %>

</div>



</body>
</html>