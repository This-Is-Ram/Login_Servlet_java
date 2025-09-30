import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class GetLoginDetailsDao {
	String url = "jdbc:mysql://localhost:3306/logindb";
	String user = "root";
	String password = "Ramonfire@@555";
	String sql = "select * from logintb where uName=? and pass=?";
	public boolean check(String uName,String pass) {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection(url,user,password);
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, uName);
			ps.setString(2, pass);
			ResultSet res = ps.executeQuery();
			if(res.next()) return true;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
