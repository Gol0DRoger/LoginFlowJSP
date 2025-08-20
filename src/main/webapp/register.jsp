<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration</title>
<link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
<div class="cont">
<h2>Register</h2>
<form action="RegisterServlet" method="post">
<label for="username">Username:</label>
<input type="text" id="username" name="username" required><br>
<label for="email">Email:</label>
<input type="text" id="username" name="email" required><br>
<label for="password" >Password:</label>
<input type="password" id="password" name="password"><br>
<button type="submit">Sign Up</button>
</form>
<p><a href="index.jsp">Back To Home</a></p>
</div>



</body>
</html>