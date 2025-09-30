<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<form action="logout" method="post">
	<input type = "submit" value="Log out">
</form>
This is our videos portal : <br>
<%

	response.setHeader("Cache-control","no-cache,no-store,must-revalidate");
	response.setHeader("Pragma", "no-cache");
	response.setDateHeader("Expires", 0);


	HttpSession sec = request.getSession();
	if(sec.getAttribute("uName")==null){
		response.sendRedirect("Login.jsp");
	}
%>
<iframe width="560" height="315" src="https://www.youtube.com/embed/OuBUUkQfBYM?si=ygoTV2a3qR7ESxjA" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
</body>
</html>