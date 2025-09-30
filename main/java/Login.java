import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class Login extends HttpServlet {
	
	public void doPost(HttpServletRequest req , HttpServletResponse res) throws IOException {
		String uName = req.getParameter("username");
		String pass= req.getParameter("password");
		
		GetLoginDetailsDao dao = new GetLoginDetailsDao();
		boolean check=dao.check(uName, pass);
		
		if(check) {
			HttpSession sec = req.getSession();
			sec.setAttribute("uName", uName);
			sec.setAttribute("pass", pass);
			res.sendRedirect("videos.jsp");
		}
		else res.sendRedirect("signup.jsp");
}
	
}
