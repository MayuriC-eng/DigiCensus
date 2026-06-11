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
 * Servlet implementation class EnumLogin
 */
public class EnumLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public EnumLogin() {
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

			String eemail = request.getParameter("eemail");
			String epassword = request.getParameter("epassword");

			PogoClass1.setEemail(eemail);

			Connection con = ConnectionDB.getConnected();

			PreparedStatement ps = con
					.prepareStatement("SELECT * FROM enumerator WHERE eemail = ? AND status = 'Approved'");
			ps.setString(1, eemail);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				response.sendRedirect("05_enumDashboard.html");
			} else {
				response.sendRedirect("errorEnum.html");
			}
		} catch (Exception e) {
			response.sendRedirect("error.html");
			e.printStackTrace();
		}

	}

}
