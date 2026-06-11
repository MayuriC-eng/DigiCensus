package dimple.r3sys.Connection_dbcon;

import java.sql.*;

public class ConnectionDB 
{
	static Connection con = null;
	public static Connection getConnected()
	{
		
		try {
			Class.forName("com.mysql.jdbc.Driver");
			 con = DriverManager.getConnection("jdbc:mysql://localhost:3306/digi_survey","root", "");
		} catch (Exception e)
		{
			e.printStackTrace();
		}
		return con;
		
	}

}
