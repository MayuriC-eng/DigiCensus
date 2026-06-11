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
 * Servlet implementation class ChangePassword
 */
public class ChangePassword extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public ChangePassword() {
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
			String oldPassword = request.getParameter("oldPassword");
			String newPassword = request.getParameter("newPassword");

			System.out.println(";;;;;;;;;;;;;;;;");
			Connection con = ConnectionDB.getConnected();

			String m = PogoClass1.getEemail();
			if (m != null) {

				System.out.println(";;;;;;;;;;;;;;;;");
				PreparedStatement ps = con
						.prepareStatement("SELECT * FROM enumerator WHERE eemail = ? AND epassword = ?");
				ps.setString(1, PogoClass1.getEemail());
				ps.setString(2, oldPassword);
				ResultSet rs = ps.executeQuery();

				while (rs.next()) {
					PreparedStatement ps1 = con
							.prepareStatement("UPDATE enumerator SET epassword = ? WHERE eemail = ?");
					ps1.setString(1, newPassword);
					ps1.setString(2, m);
					int i = ps1.executeUpdate();
					System.out.println(";;;;;;;;;;;;;;;;");

					if (i > 0) {
						response.sendRedirect("05_enumDashboard.html");
					} else {
						response.sendRedirect("errorEnum.html");
					}
				}

			}

			String c = Pogo_Citizen.getCemail();
			if (c != null) {

				PreparedStatement ps1 = con
						.prepareStatement("SELECT * FROM citizen WHERE cemail = ? AND cpassword = ?");
				ps1.setString(1, Pogo_Citizen.getCemail());
				ps1.setString(2, oldPassword);
				ResultSet rs = ps1.executeQuery();

				while (rs.next()) {
					PreparedStatement ps2 = con.prepareStatement("UPDATE citizen SET cpassword = ? WHERE cemail = ?");
					ps2.setString(1, newPassword);
					ps2.setString(2, c);
					int i = ps2.executeUpdate();
					if (i > 0) {
						response.sendRedirect("08_userDashboard.html");
					} else {
						response.sendRedirect("errorUser.html");
					}
				}

			}
		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.html");

		}
	}

}
