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
 * Servlet implementation class AddEnum
 */
public class AddEnum extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public AddEnum() {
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
			System.out.println(ename);
			String ezone = request.getParameter("ezone");
			System.out.println(ezone);
			String econtact = request.getParameter("econtact");
			System.out.println(econtact);
			String eemail = request.getParameter("eemail");
			System.out.println(eemail);
			String epassword = request.getParameter("epassword");
			System.out.println();

			PogoClass1.setEemail(eemail);

			Connection con = ConnectionDB.getConnected();
			System.out.println("Connection");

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
				String status = "Approved";
				ps1.setString(8, status);

				int i = ps1.executeUpdate();
				if (i > 0) {
					response.sendRedirect("successful.html");
				} else {
					response.sendRedirect("errorAdmin.html");
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("errorAdmin.html");
		}

	}

}
