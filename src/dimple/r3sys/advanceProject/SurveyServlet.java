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
 * Servlet implementation class SurveyServlet
 */
public class SurveyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public SurveyServlet() {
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
			int flag = 0;
			int sID = 0;
			String cname = request.getParameter("cname");
			System.out.println(cname);
			String ccontact = request.getParameter("ccontact");
			System.out.println(ccontact);
			String caddress = request.getParameter("caddress");
			System.out.println(caddress);
			String cgender = request.getParameter("cgender");
			System.out.println(cgender);
			String cemail = request.getParameter("cemail");
			System.out.println(cemail);
			String chouseholdSize = request.getParameter("chouseholdSize");
			System.out.println(chouseholdSize);
			String cicome = request.getParameter("cicome");
			System.out.println();
			String ceducation = request.getParameter("ceducation");
			System.out.println();
			String surveyDate = request.getParameter("surveyDate");
			System.out.println("hiiiii");

			Connection con = ConnectionDB.getConnected();
			System.out.println("hiiiii");

			String m = PogoClass1.getEemail();

			if (m != null) {
				PreparedStatement ps = con.prepareStatement("select * from enumerator where eemail=?");
				ps.setString(1, PogoClass1.getEemail());
				ResultSet rs = ps.executeQuery();
				while (rs.next()) {
					flag = 1;
					PreparedStatement ps1 = con
							.prepareStatement("insert into survey_data values(?,?,?,?,?,?,?,?,?,?,?)");
					ps1.setInt(1, sID);
					ps1.setString(2, PogoClass1.getEemail());
					ps1.setString(3, cname);
					ps1.setString(4, ccontact);
					ps1.setString(5, caddress);
					ps1.setString(6, cgender);
					ps1.setString(7, cemail);
					ps1.setString(8, chouseholdSize);
					ps1.setString(9, cicome);
					ps1.setString(10, ceducation);
					ps1.setString(11, surveyDate);
					System.out.println("hiiiii");

					int i = ps1.executeUpdate();
					if (i > 0) {
						response.sendRedirect("05_enumDashboard.html");
					} else {
						response.sendRedirect("errorEnum.html");
					}
				}
			} else {
				PreparedStatement ps2 = con.prepareStatement("select * from citizen where cemail=?");
				ps2.setString(1, Pogo_Citizen.getCemail());
				ResultSet rs = ps2.executeQuery();
				System.out.println("hiiiii");
				while (rs.next()) {

					PreparedStatement ps3 = con
							.prepareStatement("insert into survey_data values(?,?,?,?,?,?,?,?,?,?,?)");
					ps3.setInt(1, sID);
					ps3.setString(2, null);
					System.out.println("hiiiii");
					ps3.setString(3, cname);
					ps3.setString(4, ccontact);
					ps3.setString(5, caddress);
					ps3.setString(6, cgender);
					ps3.setString(7, cemail);
					ps3.setString(8, chouseholdSize);
					ps3.setString(9, cicome);
					ps3.setString(10, ceducation);
					ps3.setString(11, surveyDate);

					int i = ps3.executeUpdate();
					if (i > 0) {
						response.sendRedirect("08_userDashboard.html");
					} else {
						response.sendRedirect("errorUser.html");
					}

				}

			}

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("errorEnum.html");
		}

	}

}
