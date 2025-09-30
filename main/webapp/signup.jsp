<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign up</title>
</head>
<body>
<%
	response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1.
	response.setHeader("Pragma", "no-cache"); // HTTP 1.0.
	response.setDateHeader("Expires", 0); // Proxies.

%>
	Sign up Here : <br>
	<form action="signup" method="post">
			Username: <input type="text" name="username">
			Password: <input type="password" name="password"> <br>
			<input type="submit" value="Sign up">
	</form>
</body>
</html>