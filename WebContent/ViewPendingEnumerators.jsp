<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="dimple.r3sys.Connection_dbcon.ConnectionDB"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Pending Enumerator List</title>
<link
	href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
:root {
	/* Palette based on the provided image - soft blues */ -
	-background-light-blue: #E0F2F7;
	/* Very light blue for overall background */ -
	-header-blue: #A8D1E0; /* Muted blue for header/container */ -
	-main-content-bg: #F0F5F9; /* A very light, almost white blue */ -
	-table-header-bg: #7DB0E0; /* Accent blue for table headers */ -
	-table-row-even: #EBF7FC; /* Lighter blue for even rows */ -
	-table-row-odd: #FFFFFF; /* White for odd rows */ -
	-background-darker-blue: #D0EEF5;
	/* Slightly darker for hover, derived from light blue */
	/* Text colors */ -
	-text-dark-blue: #364F6B; /* Dark blue for primary text */ -
	-text-muted-blue: #6A8EAE; /* Muted blue for secondary text */ -
	-text-light: #F0F5F9; /* Light text on darker backgrounds */
	/* Accent/Button colors */ -
	-accent-blue-button: #007bff;
	/* Main accent blue for buttons/active states */ -
	-hover-blue-button: #0056b3; /* Darker blue on hover */
	/* Shadow and Border refinements */ -
	-shadow-soft: rgba(0, 0, 0, 0.1); /* Lighter, more diffused shadow */ -
	-border-soft: rgba(255, 255, 255, 0.7);
	/* More opaque inner border for frosted effect */ -
	-table-border: rgba(0, 0, 0, 0.08); /* Light border for table cells */
}

body {
	font-family: 'Montserrat', sans-serif;
	background-color: var(- -background-light-blue);
	display: flex;
	flex-direction: column;
	align-items: center; /* This centers items horizontally */
	min-height: 100vh;
	margin: 0;
	padding: 20px;
	box-sizing: border-box;
	position: relative;
	overflow-x: hidden; /* Prevent horizontal scroll */
}

/* Subtle background animation */
body::before {
	content: '';
	position: absolute;
	top: -10%;
	left: -10%;
	width: 120%;
	height: 120%;
	background: radial-gradient(circle at 15% 20%, rgba(125, 176, 224, 0.1)
		0%, transparent 40%),
		radial-gradient(circle at 85% 70%, rgba(77, 139, 187, 0.08) 0%,
		transparent 50%),
		radial-gradient(circle at 40% 95%, rgba(168, 209, 224, 0.06) 0%,
		transparent 60%);
	animation: moveBackground 60s linear infinite alternate;
	z-index: -1;
}

@
keyframes moveBackground { 0% {
	transform: translate(0, 0);
}

100%
{
transform
:
 
translate
(-5%
,
-5%);
}
}
.dashboard-header { /* Reusing header style for title container */
	background-color: var(- -header-blue);
	color: var(- -text-dark-blue);
	padding: 30px; /* Increased padding for larger card */
	border-radius: 15px;
	text-align: center;
	box-shadow: 0 5px 15px var(- -shadow-soft);
	width: 100%;
	max-width: 1400px; /* Further expanded max width for the header */
	box-sizing: border-box;
	backdrop-filter: blur(10px) brightness(1.08);
	-webkit-backdrop-filter: blur(10px) brightness(1.08);
	border: 1px solid var(- -border-soft);
	margin-bottom: 30px;
	z-index: 1;
}

.dashboard-header h1 {
	font-family: 'Playfair Display', serif;
	margin: 0;
	font-size: 2.8em;
	letter-spacing: 0.8px;
	text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.05);
	color: var(- -text-dark-blue);
}

.table-container {
	background-color: var(- -main-content-bg);
	/* Light background for the table container */
	padding: 40px; /* Increased padding for larger card */
	border-radius: 15px;
	box-shadow: 0 8px 20px var(- -shadow-soft);
	backdrop-filter: blur(10px) brightness(1.08);
	-webkit-backdrop-filter: blur(10px) brightness(1.08);
	border: 1px solid var(- -border-soft);
	width: 100%;
	max-width: 1400px;
	/* Further expanded max width for the table container */
	box-sizing: border-box;
	overflow-x: auto;
	/* Allow horizontal scrolling for table on small screens */
	z-index: 1;
}

table {
	width: 100%;
	border-collapse: separate;
	/* Use separate for border-radius on cells */
	border-spacing: 0; /* Remove space between cell borders */
	margin-top: 20px;
	font-size: 0.95em;
	color: var(- -text-dark-blue);
}

th, td {
	padding: 12px 15px;
	text-align: left;
	border-bottom: 1px solid var(- -table-border); /* Light border */
}

th {
	background-color: var(- -table-header-bg); /* Accent blue for headers */
	color: white; /* White text on accent blue header */
	font-weight: 600;
	position: sticky; /* Sticky header for scrolling tables */
	top: 0;
	z-index: 2; /* Ensure header stays above scrolling content */
}

/* Rounded corners for first/last header cells */
th:first-child {
	border-top-left-radius: 8px;
}

th:last-child {
	border-top-right-radius: 8px;
}

tr:nth-child(even) {
	background-color: var(- -table-row-even);
	/* Lighter blue for even rows */
}

tr:nth-child(odd) {
	background-color: var(- -table-row-odd); /* White for odd rows */
}

tr:hover {
	background-color: var(- -background-darker-blue);
	/* Slightly darker blue on row hover */
	cursor: pointer;
	transition: background-color 0.2s ease;
}

/* Styling for the "No Pending Enumerator" message */
.no-data-message {
	text-align: center;
	font-size: 1.8em;
	color: var(- -text-dark-blue);
	margin-top: 50px;
	padding: 20px;
	background-color: var(- -main-content-bg);
	border-radius: 10px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	max-width: 600px;
	margin-left: auto;
	margin-right: auto;
}

/* Styling for the "Back to Dashboard" link (if applicable) */
.back-link-container {
	width: 100%;
	max-width: 1400px; /* Further expanded max width */
	text-align: center;
	margin-top: 30px;
	z-index: 1;
}

.back-link {
	display: inline-flex; /* Use flex for icon and text */
	align-items: center;
	padding: 12px 25px;
	background-color: var(- -accent-blue-button);
	color: white;
	text-decoration: none;
	border-radius: 25px; /* Pill shape */
	font-weight: 600;
	font-size: 1em;
	box-shadow: 0 5px 15px rgba(0, 123, 255, 0.4);
	transition: transform 0.2s ease, box-shadow 0.2s ease, background-color
		0.3s ease;
}

.back-link .fas {
	margin-right: 10px;
}

.back-link:hover {
	transform: translateY(-3px);
	background-color: var(- -hover-blue-button);
	box-shadow: 0 8px 20px rgba(0, 123, 255, 0.6);
}

.back-link:active {
	transform: translateY(0);
	box-shadow: 0 3px 10px rgba(0, 123, 255, 0.3);
}

/* Responsive Adjustments */
@media ( max-width : 768px) {
	.dashboard-header, .table-container, .back-link-container,
		.no-data-message {
		padding: 15px;
		margin: 0 10px 20px 10px; /* Adjust margins for smaller screens */
		border-radius: 10px;
	}
	.dashboard-header h1 {
		font-size: 2.2em;
	}
	th, td {
		padding: 10px 12px;
		font-size: 0.9em;
	}
	th:first-child {
		border-top-left-radius: 6px;
	}
	th:last-child {
		border-top-right-radius: 6px;
	}
	.back-link {
		padding: 10px 20px;
		font-size: 0.9em;
	}
	.no-data-message {
		font-size: 1.5em;
	}
}

@media ( max-width : 480px) {
	.dashboard-header h1 {
		font-size: 1.8em;
	}
	th, td {
		padding: 8px 10px;
		font-size: 0.8em;
	}
	.back-link {
		padding: 8px 15px;
		font-size: 0.8em;
	}
	.no-data-message {
		font-size: 1.2em;
	}
}
</style>
</head>
<body>
	<div class="dashboard-header">
		<h1>Pending Enumerators</h1>
	</div>

	<div class="table-container">
		<%
			try {
				int flag = 0;
				Connection con = ConnectionDB.getConnected();

				PreparedStatement ps = con.prepareStatement("select * from enumerator where status = 'pending' ");

				ResultSet rs1 = ps.executeQuery();
				System.out.println("Stage 1");
				while (rs1.next()) {
					if (flag == 0) {
		%>
		<table>
			<thead>
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Contact</th>
					<th>Zone</th>
					<th>Email</th>
					<th>Date of Register</th>
					<th>Survey Conducted</th>
				</tr>
			</thead>
			<tbody>
				<%
					flag++;
							}
				%>
				<tr>
					<td><%=rs1.getInt(1)%></td>
					<td><%=rs1.getString(2)%></td>
					<td><%=rs1.getString(3)%></td>
					<td><%=rs1.getString(4)%></td>
					<td><%=rs1.getString(5)%></td>

					<td><%=rs1.getString(8)%></td>
					<td><%=rs1.getString(6)%></td>
				</tr>
				<%
					}

						if (flag == 0) // If flag is still 0, no pending enumerators were found
						{
				%>
				<div class="no-data-message">
					<h1>NO PENDING ENUMERATOR..!!</h1>
				</div>
				<%
					}
					}

					catch (Exception e) {
						response.sendRedirect("error.html");
					}
				%>
			</tbody>
		</table>
		<%-- Close table tag here if it was opened --%>
		<%
			// The original code had an 'else' block here which would redirect.
			// This 'else' block was outside the 'if(flag != 1)' check and would
			// always redirect if flag was 1 (meaning data was displayed).
			// I've removed this redundant and problematic 'else' redirect.
			// The error handling is now only in the catch block.
		%>
	</div>

	<div class="back-link-container">
		<a href="04_adminDashboard.html" class="back-link"> <i
			class="fas fa-arrow-left"></i> Back to Dashboard
		</a>
	</div>
</body>
</html>
