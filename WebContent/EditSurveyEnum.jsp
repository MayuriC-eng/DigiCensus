<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="dimple.r3sys.Connection_dbcon.ConnectionDB"%>
<%@page import="java.sql.*"%>
<%@page import="dimple.r3sys.advanceProject.Pogo_Citizen"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Edit Citizen Survey Data (Enumerator)</title>
<link
	href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap"
	rel="stylesheet">
<style>
:root {
	/* Palette based on the provided image */ -
	-soft-blue-bg: #E0F2F7; /* Lightest blue for background */ -
	-medium-blue-card: #CDE7F0;
	/* Slightly darker blue for card background */ -
	-dark-blue-text: #364F6B; /* Deep blue for primary text/headers */ -
	-accent-blue-button: #7DB0E0;
	/* A soft, gentle vibrant blue for buttons */ -
	-hover-blue-button: #639CCF; /* Darker blue on button hover */ -
	-input-border: #A8D1E0; /* Border color for inputs */ -
	-placeholder-text: #6A8EAE; /* Placeholder text color */ -
	-link-blue: #2A60A0; /* Stronger blue for links */ -
	-shadow-color: rgba(54, 79, 107, 0.2); /* Soft shadow from dark blue */
	-
	-error-bg: #FFEBEE; /* Light red for error messages */ -
	-error-text: #D32F2F; /* Dark red for error text */ -
	-border-soft: rgba(255, 255, 255, 0.5);
	/* Soft inner border for frosted effect */
}

body {
	font-family: 'Montserrat', sans-serif;
	background-color: var(- -soft-blue-bg);
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 100vh;
	/* Changed from height to min-height to allow scrolling */
	margin: 0;
	padding: 20px;
	box-sizing: border-box;
	overflow-x: hidden; /* Prevent horizontal scrollbar */
	overflow-y: auto; /* Allow vertical scrolling */
	position: relative; /* For pseudo-elements */
}

/* Subtle background animation for "ruffle effect" */
body::before, body::after {
	content: '';
	position: fixed; /* Fixed position so they don't scroll with content */
	top: -10%;
	left: -10%;
	width: 120%;
	height: 120%;
	z-index: -2;
	/* Ensure these are behind the main content and other pseudo-elements */
	filter: blur(15px); /* Add a subtle blur to the layers */
	opacity: 0.7; /* Slightly reduce opacity for a softer look */
	background-repeat: no-repeat;
	pointer-events: none;
	/* Make sure they don't interfere with mouse events */
}

body::before {
	background: radial-gradient(circle at 15% 20%, rgba(125, 176, 224, 0.15)
		0%, transparent 40%),
		radial-gradient(circle at 85% 70%, rgba(77, 139, 187, 0.12) 0%,
		transparent 50%),
		radial-gradient(circle at 40% 95%, rgba(168, 209, 224, 0.1) 0%,
		transparent 60%);
	animation: moveBackground1 60s linear infinite alternate;
}

body::after {
	background: radial-gradient(circle at 70% 30%, rgba(190, 223, 235, 0.1)
		0%, transparent 35%),
		radial-gradient(circle at 25% 80%, rgba(140, 190, 210, 0.08) 0%,
		transparent 45%);
	animation: moveBackground2 80s linear infinite alternate-reverse;
	/* Different animation for second layer */
}

@
keyframes moveBackground1 { 0% {
	transform: translate(0, 0) scale(1);
}

100%
{
transform


:

 

translate


(-5%
,
-5%)
scale


(1
.05


);
}
}
@
keyframes moveBackground2 { 0% {
	transform: translate(5%, 5%) scale(0.95);
}

100%
{
transform


:

 

translate


(0
,
0)
scale


(1);
}
}
.survey-container {
	background-color: var(- -medium-blue-card);
	padding: 40px; /* Increased padding */
	border-radius: 15px; /* More rounded corners */
	box-shadow: 0 8px 25px var(- -shadow-color);
	/* Stronger, softer shadow */
	width: 100%;
	max-width: 600px; /* Adjusted max-width for survey form */
	box-sizing: border-box;
	border: 1px solid var(- -border-soft); /* Soft inner border */
	backdrop-filter: blur(8px) brightness(1.05); /* Frosted glass effect */
	-webkit-backdrop-filter: blur(8px) brightness(1.05);
	margin-top: 20px;
	/* Add some margin for responsiveness on smaller screens */
	margin-bottom: 20px;
	position: relative; /* To contain messages within */
	z-index: 1; /* Ensure container is above background pseudo-elements */
}

.survey-container h2 {
	text-align: center;
	color: var(- -dark-blue-text);
	margin-bottom: 30px;
	font-size: 2.2em;
	font-family: 'Playfair Display', serif; /* Elegant font for title */
	letter-spacing: 0.5px;
	text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.05);
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 8px;
	color: var(- -dark-blue-text);
	font-weight: 500; /* Slightly bolder */
	font-size: 0.95em;
}

input[type="text"], input[type="email"], input[type="number"],
	/* Added for chouseholdSize */ input[type="date"],
	/* Added for surveyData */ textarea {
	width: 100%; /* Full width within padding */
	padding: 12px;
	border: 1px solid var(- -input-border);
	border-radius: 8px; /* More rounded */
	box-sizing: border-box;
	font-size: 1em;
	color: var(- -dark-blue-text);
	background-color: rgba(255, 255, 255, 0.7);
	/* Slightly translucent background */
	transition: border-color 0.3s ease, background-color 0.3s ease,
		box-shadow 0.3s ease;
}

textarea {
	resize: vertical; /* Allow vertical resizing */
	min-height: 80px; /* Minimum height for textarea */
}

input[type="text"]::placeholder, input[type="email"]::placeholder, input[type="number"]::placeholder,
	input[type="date"]::placeholder, textarea::placeholder {
	color: var(- -placeholder-text);
	opacity: 0.8;
}

input[type="text"]:focus, input[type="email"]:focus, input[type="number"]:focus,
	input[type="date"]:focus, textarea:focus {
	outline: none;
	border-color: var(- -accent-blue-button);
	background-color: rgba(255, 255, 255, 0.9);
	box-shadow: 0 0 0 3px rgba(125, 176, 224, 0.3); /* Soft focus glow */
}

/* Styles for disabled/readonly inputs */
input[readonly], textarea[readonly] {
	background-color: rgba(255, 255, 255, 0.4);
	/* Slightly darker/more opaque for disabled */
	cursor: not-allowed;
	opacity: 0.8;
}

input[readonly]:focus, textarea[readonly]:focus {
	border-color: var(- -input-border);
	/* Keep original border color on focus for readonly */
	box-shadow: none; /* Remove focus glow for readonly */
}

input[type="radio"][disabled] {
	cursor: not-allowed;
	opacity: 0.6;
}
/* Style the label next to a disabled radio button */
input[type="radio"][disabled]+label {
	cursor: not-allowed;
	opacity: 0.6;
}

.gender-options {
	display: flex;
	gap: 20px; /* Increased gap */
	margin-top: 5px;
	flex-wrap: wrap; /* Allow wrapping on smaller screens */
}

.gender-options label {
	display: flex;
	align-items: center;
	margin-bottom: 0; /* Reset default label margin */
	cursor: pointer;
	color: var(- -dark-blue-text);
	font-weight: 400; /* Regular weight for radio labels */
}

input[type="radio"] {
	-webkit-appearance: none; /* Hide default radio button */
	-moz-appearance: none;
	appearance: none;
	width: 18px; /* Custom radio size */
	height: 18px;
	border: 2px solid var(- -input-border);
	border-radius: 50%;
	margin-right: 8px; /* Space between radio and text */
	position: relative;
	cursor: pointer;
	background-color: rgba(255, 255, 255, 0.7);
	transition: all 0.2s ease;
	flex-shrink: 0; /* Prevent shrinking */
}

input[type="radio"]:checked {
	background-color: var(- -accent-blue-button);
	border-color: var(- -accent-blue-button);
	box-shadow: 0 0 0 3px rgba(125, 176, 224, 0.3);
}

input[type="radio"]:checked::before {
	content: '';
	display: block;
	width: 8px; /* Inner dot */
	height: 8px;
	background-color: white;
	border-radius: 50%;
	position: absolute;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%);
}

input[type="radio"]:focus {
	outline: none;
	box-shadow: 0 0 0 3px rgba(125, 176, 224, 0.3);
}

input[type="submit"] {
	width: 100%;
	padding: 14px;
	background-color: var(- -accent-blue-button);
	color: white;
	border: none;
	border-radius: 8px; /* More rounded */
	cursor: pointer;
	font-size: 1.15em;
	font-weight: 600;
	transition: background-color 0.3s ease, transform 0.2s ease;
	margin-top: 15px; /* Adjusted margin */
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
}

input[type="submit"]:hover {
	background-color: var(- -hover-blue-button);
	transform: translateY(-2px);
	box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
}

/* Responsive Adjustments */
@media ( max-width : 768px) {
	.survey-container {
		padding: 30px;
		border-radius: 10px;
	}
	.survey-container h2 {
		font-size: 1.8em;
		margin-bottom: 25px;
	}
	input[type="text"], input[type="email"], input[type="number"], input[type="date"],
		textarea {
		padding: 10px;
		font-size: 0.95em;
	}
	input[type="submit"] {
		padding: 12px;
		font-size: 1.1em;
	}
	.gender-options {
		gap: 15px;
	}
	.gender-options label {
		font-size: 0.9em;
	}
	input[type="radio"] {
		width: 16px;
		height: 16px;
		margin-right: 6px;
	}
	input[type="radio"]:checked::before {
		width: 7px;
		height: 7px;
	}
}

@media ( max-width : 480px) {
	body {
		padding: 15px;
	}
	.survey-container {
		padding: 25px;
		border-radius: 8px;
	}
	.survey-container h2 {
		font-size: 1.6em;
		margin-bottom: 20px;
	}
	label {
		font-size: 0.9em;
	}
	input[type="text"], input[type="email"], input[type="number"], input[type="date"],
		textarea {
		padding: 10px;
		font-size: 0.9em;
	}
	input[type="submit"] {
		padding: 10px;
		font-size: 1em;
	}
	.gender-options {
		flex-direction: column; /* Stack gender options vertically */
		gap: 8px;
	}
}
</style>
</head>
<body>

	<%
		Connection con = null;
		PreparedStatement ps1 = null;
		ResultSet rs2 = null;
		PreparedStatement psUpdate = null;

		try {
			int sID = 0;
			String sIDParam = request.getParameter("sID");
			if (sIDParam != null && !sIDParam.isEmpty()) {
				sID = Integer.parseInt(sIDParam);
			} else {
				out.println(
						"<div class='survey-container'><p style='text-align: center; color: var(--error-text); background-color: var(--error-bg); padding: 15px; border-radius: 8px;'>Error: Survey ID (sID) not provided.</p></div>");
				return;
			}

			con = ConnectionDB.getConnected();

			ps1 = con.prepareStatement("select * from survey_data where sID = ? ");
			ps1.setInt(1, sID);
			rs2 = ps1.executeQuery();
			System.out.println("Stage 1: Successfully executed query for display.");

			if (rs2.next()) {
	%>
	<div class="survey-container">
		<h2>Edit Citizen Survey Data</h2>
		<%-- Form action points back to itself to handle POST request --%>
		<form action="EditSurveyEnum.jsp?sID=<%=sID%>" method="post">
			<%-- Hidden input to pass sID for update --%>
			<input type="hidden" name="sID" value="<%=sID%>">

			<div class="form-group">
				<label for="cname">Name:</label> <input type="text" id="cname"
					name="cname" value="<%=rs2.getString("cname")%>">
			</div>

			<div class="form-group">
				<label for="ccontact">Contact:</label> <input type="text"
					id="ccontact" name="ccontact"
					value="<%=rs2.getString("ccontact")%>">
			</div>

			<div class="form-group">
				<label for="caddress">Address:</label>
				<textarea id="caddress" name="caddress"><%=rs2.getString("caddress")%></textarea>
			</div>

			<div class="form-group">
				<label>Gender:</label>
				<%-- Corrected name to cgender, and assuming it's a text input.
                 If it's a dropdown or radio, adjust input type and options. --%>
				<input type="text" id="cgender" name="cgender"
					value="<%=rs2.getString("cgender")%>">
			</div>

			<div class="form-group">
				<label for="cemail">Email:</label>
				<%-- Made email readonly to ensure the correct record is updated --%>
				<input type="email" id="cemail" name="cemail"
					value="<%=rs2.getString("cemail")%>" readonly="readonly">
			</div>

			<div class="form-group">
				<label for="chouseholdSize">Household Size:</label>
				<%-- Corrected ID and name to chouseholdSize as per your DB --%>
				<input type="number" id="chouseholdSize" name="chouseholdSize"
					value="<%=rs2.getString("chouseholdSize")%>">
			</div>

			<div class="form-group">
				<label for="cicome">Income Level:</label>
				<%-- Corrected ID and name to cicome as per your DB --%>
				<input type="text" id="cicome" name="cicome"
					value="<%=rs2.getString("cicome")%>">
			</div>

			<div class="form-group">
				<label for="ceducation">Education Level:</label> <input type="text"
					id="ceducation" name="ceducation"
					value="<%=rs2.getString("ceducation")%>">
			</div>

			<div class="form-group">
				<label for="surveyData">Survey Date:</label>
				<%-- Corrected ID and name to surveyData as per your DB --%>
				<input type="date" id="surveyData" name="surveyData"
					value="<%=rs2.getDate("surveyData")%>">
			</div>

			<div class="form-group">
				<input type="submit" value="Update Survey">
			</div>
		</form>
	</div>
	<%
		} else {
				out.println(
						"<div class='survey-container'><p style='text-align: center; color: var(--error-text); background-color: var(--error-bg); padding: 15px; border-radius: 8px;'>No survey data found for Survey ID: "
								+ sID + "</p></div>");
			}

			if ("POST".equalsIgnoreCase(request.getMethod())) {
				if (con == null || con.isClosed()) {
					con = ConnectionDB.getConnected();
				}

				int submittedSID = Integer.parseInt(request.getParameter("sID"));
				String cname = request.getParameter("cname");
				String ccontact = request.getParameter("ccontact");
				String caddress = request.getParameter("caddress");
				String cgender = request.getParameter("cgender");
				String cemail = request.getParameter("cemail");
				String chouseholdSizeStr = request.getParameter("chouseholdSize");
				String cicome = request.getParameter("cicome");
				String ceducation = request.getParameter("ceducation");
				String surveyDataStr = request.getParameter("surveyData");

				int chouseholdSize = 0;
				if (chouseholdSizeStr != null && !chouseholdSizeStr.isEmpty()) {
					try {
						chouseholdSize = Integer.parseInt(chouseholdSizeStr);
					} catch (NumberFormatException nfe) {
						System.err.println("ERROR: Invalid chouseholdSize number format: " + chouseholdSizeStr);
					}
				}

				String updateSql = "UPDATE survey_data SET "
						+ "cname = ?, ccontact = ?, caddress = ?, cgender = ?, "
						+ "cemail = ?, chouseholdSize = ?, cicome = ?, ceducation = ?, surveyData = ? "
						+ "WHERE sID = ?";
				psUpdate = con.prepareStatement(updateSql);

				psUpdate.setString(1, cname);
				psUpdate.setString(2, ccontact);
				psUpdate.setString(3, caddress);
				psUpdate.setString(4, cgender);
				psUpdate.setString(5, cemail);
				psUpdate.setInt(6, chouseholdSize);
				psUpdate.setString(7, cicome);
				psUpdate.setString(8, ceducation);

				if (surveyDataStr != null && !surveyDataStr.isEmpty()) {
					psUpdate.setDate(9, Date.valueOf(surveyDataStr));
				} else {
					psUpdate.setNull(9, java.sql.Types.DATE);
				}

				psUpdate.setInt(10, submittedSID);

				int rowsAffected = psUpdate.executeUpdate();
				System.out.println("Stage 2: Update query executed. Rows affected: " + rowsAffected);

				if (rowsAffected > 0) {
					out.println(
							"<div class='survey-container'><p style='text-align: center; color: green;'>Survey data updated successfully!</p></div>");
					response.sendRedirect("ViewSurveyDataEnum.jsp"); // This will reload the list
				} else {
					out.println(
							"<div class='survey-container'><p style='text-align: center; color: red;'>Failed to update survey data. Record not found or no changes made.</p></div>");
				}
			}
		} catch (NumberFormatException nfe) {
			nfe.printStackTrace();
			out.println(
					"<div class='survey-container'><p style='text-align: center; color: var(--error-text); background-color: var(--error-bg); padding: 15px; border-radius: 8px;'>Error: Invalid number format for Survey ID or Household Size.</p></div>");
		} catch (SQLException sqle) {
			sqle.printStackTrace();
			out.println(
					"<div class='survey-container'><p style='text-align: center; color: var(--error-text); background-color: var(--error-bg); padding: 15px; border-radius: 8px;'>Database error: "
							+ sqle.getMessage() + "</p></div>");
		} catch (Exception e) {
			e.printStackTrace();
			out.println(
					"<div class='survey-container'><p style='text-align: center; color: var(--error-text); background-color: var(--error-bg); padding: 15px; border-radius: 8px;'>An unexpected error occurred: "
							+ e.getMessage() + "</p></div>");
			response.sendRedirect("errorAdmin.html");
		}
	%>

</body>
</html>