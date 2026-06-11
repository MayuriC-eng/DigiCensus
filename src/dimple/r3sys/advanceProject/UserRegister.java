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
 * Servlet implementation class UserRegister
 */
public class UserRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UserRegister() {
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
			int cID = 0;
			String cname = request.getParameter("cname");
			String cage = request.getParameter("cage");
			String cgender = request.getParameter("cgender");
			String caddress = request.getParameter("caddress");
			String ccontact = request.getParameter("ccontact");
			String cemail = request.getParameter("cemail");
			String cpassword = request.getParameter("cpassword");

			Pogo_Citizen.setCemail(ccontact);
			Pogo_Citizen.setCemail(cname);
			Pogo_Citizen.setCemail(caddress);

			Connection con = ConnectionDB.getConnected();

			PreparedStatement ps = con.prepareStatement("select * from citizen where cemail = ?");
			ps.setString(1, cemail);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				response.sendRedirect("error.html");
			} else {

				PreparedStatement ps1 = con.prepareStatement("insert into citizen values(?,?,?,?,?,?,?,?,?)");
				ps1.setInt(1, cID);
				ps1.setString(2, cname);
				ps1.setString(3, cage);
				ps1.setString(4, cgender);
				ps1.setString(5, caddress);
				ps1.setString(6, ccontact);
				ps1.setString(7, cemail);
				ps1.setString(8, cpassword);
				String created_at = null;
				ps1.setString(9, created_at);

				int i = ps1.executeUpdate();
				if (i > 0) {
					response.sendRedirect("06_userLogin.html");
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
