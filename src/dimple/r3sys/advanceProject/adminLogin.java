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
 * Servlet implementation class adminLogin
 */
public class adminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public adminLogin() {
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

		//

		try {

			String aemail = request.getParameter("aemail");
			System.out.println(aemail);
			String apassword = request.getParameter("apassword ");
			System.out.println(apassword);

			Connection con = ConnectionDB.getConnected();
			System.out.println("Connection");

			PreparedStatement ps = con.prepareStatement("select * from admin where aemail = ?");
			ps.setString(1, aemail);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				response.sendRedirect("04_adminDashboard.html");
			} else {
				response.sendRedirect("error.html");

			}

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.html");
		}

	}

}
