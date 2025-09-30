<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
</head>
<body>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1.
response.setHeader("Pragma", "no-cache"); // HTTP 1.0.
response.setDateHeader("Expires", 0); // Proxies.
%>

	Login Here : <br>
	<form action="Login" method="post">
			Username: <input type="text" name="username">
			Password: <input type="password" name="password"> <br>
			<input type="submit" value="Login">
	</form>
	<br><br><br>
	Create Account :<a href="/signup">Sign up</a>
</body>
</html>