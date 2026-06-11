package dimple.r3sys.advanceProject;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dimple.r3sys.Connection_dbcon.ConnectionDB;

/**
 * Servlet implementation class Enumerator_Register
 */
public class Enumerator_Register extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public Enumerator_Register() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);

		try {

			int eID = 0;
			String ename = request.getParameter("ename");
			String ezone = request.getParameter("ezone");
			String econtact = request.getParameter("econtact");
			String eemail = request.getParameter("eemail");
			String epassword = request.getParameter("epassword");

			PogoClass1.seteID(eID);

			Connection con = ConnectionDB.getConnected();

			PreparedStatement ps = con.prepareStatement("select * from enumerator where eemail = ?");
			ps.setString(1, eemail);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				response.sendRedirect("error.html");
			} else {

				PreparedStatement ps1 = con.prepareStatement("insert into enumerator values(?,?,?,?,?,?,?,?)");
				ps1.setInt(1, eID);
				ps1.setString(2, ename);
				ps1.setString(3, ezone);
				ps1.setString(4, econtact);
				ps1.setString(5, eemail);
				ps1.setString(6, epassword);
				String created_at = null;
				ps1.setString(7, created_at);
				String status = "pending";
				ps1.setString(8, status);

				int i = ps1.executeUpdate();
				if (i > 0) {
					response.sendRedirect("02_Enumlogin.html");
				} else {
					response.sendRedirect("error.html");
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.html");
		}

	}

}
