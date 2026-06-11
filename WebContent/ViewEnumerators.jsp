<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@page import="dimple.r3sys.Connection_dbcon.ConnectionDB"%>
<%@page import="dimple.r3sys.advanceProject.PogoClass1"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Enumerator List</title>
<link
	href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	xintegrity="sha512-Fo3rlroj8iE/cwxo3m7t/wQ3v8eGz+a3f0tqI3c5tF5+5j5G3o3i/o2Kx6e9h10TfQ/g1NqI8L5g5g5g=="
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
	-hover-blue-button: #0056b3; /* Darker blue on hover */ -
	-approve-green: #28a745; /* Green for approve button */ -
	-approve-green-hover: #218838; /* Darker green on hover */ -
	-disapprove-blue-grey: #aebfd4; /* Muted blue-grey for disapprove */ -
	-disapprove-blue-grey-hover: #97a8be;
	/* Darker muted blue-grey on hover */ -
	-delete-red: #dc3545; /* Red for delete button */ -
	-delete-red-hover: #c82333; /* Darker red on hover */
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

/* Styling for action buttons */
.btn {
	display: inline-block;
	padding: 8px 15px; /* Adjusted padding for better button size */
	font-size: 0.9em; /* Slightly smaller font for buttons */
	cursor: pointer;
	text-align: center;
	text-decoration: none;
	outline: none;
	border: none;
	border-radius: 5px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2); /* Softer shadow */
	transition: transform 0.2s ease, background-color 0.3s ease, box-shadow
		0.2s ease;
	margin: 2px; /* Small margin between buttons */
}

.btn:hover {
	transform: translateY(-1px);
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
}

.btn:active {
	transform: translateY(0);
	box-shadow: 0 1px 3px rgba(0, 0, 0, 0.2);
}

.btn.approve {
	background-color: var(- -approve-green); /* Green for approve */
	color: white; /* White text for contrast */
}

.btn.approve:hover {
	background-color: var(- -approve-green-hover);
}

.btn.disapprove {
	background-color: var(- -disapprove-blue-grey);
	/* Muted blue-grey for disapprove */
	color: var(- -text-dark-blue);
	/* Dark text for contrast on light background */
}

.btn.disapprove:hover {
	background-color: var(- -disapprove-blue-grey-hover);
}

.btn.delete {
	background-color: var(- -delete-red); /* Red for delete */
	color: white; /* White text for contrast */
}

.btn.delete:hover {
	background-color: var(- -delete-red-hover);
}

/* Center content within action button cells */
.action-buttons-cell {
	text-align: center;
	white-space: nowrap; /* Prevent buttons from wrapping */
}

/* Styling for the "Back to Dashboard" link */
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
	.dashboard-header, .table-container, .back-link-container {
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
	.btn {
		padding: 6px 10px;
		font-size: 0.8em;
	}
	.back-link {
		padding: 10px 20px;
		font-size: 0.9em;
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
	.btn {
		padding: 5px 8px;
		font-size: 0.75em;
	}
	.back-link {
		padding: 8px 15px;
		font-size: 0.8em;
	}
}
</style>
</head>
<body>
	<div class="dashboard-header">
		<h1>Enumerator Details</h1>
	</div>

	<div class="table-container">
		<table>
			<thead>
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Contact</th>
					<th>Zone</th>
					<th>Email</th>
					<th>Date of Register</th>
					<th>Status</th>
					<th colspan="2">Action</th>
				</tr>
			</thead>
			<tbody>
				<%
					try {
						Connection con = ConnectionDB.getConnected();

						PreparedStatement ps = con.prepareStatement("select * from enumerator ");
						ResultSet rs1 = ps.executeQuery();
						System.out.println("Stage 1: Successfully executed query.");
						while (rs1.next()) {
							String name = rs1.getString(2);
							String contact = rs1.getString(3);
							String zone = rs1.getString(4);
							String email = rs1.getString(5);

							String dateOfRegister = rs1.getString(8);
							String status = rs1.getString(7);
				%>
				<tr>
					<td><%=rs1.getInt(1)%></td>
					<td><%=name%></td>
					<td><%=contact%></td>
					<td><%=zone%></td>
					<td><%=email%></td>
					<td><%=dateOfRegister%></td>
					<td><%=status%></td>

					<td class="action-buttons-cell"><a class="btn approve"
						href="updateStatusEnum.jsp?eID=<%=rs1.getInt(1)%>&status=Approved">Approve</a>
						<a class="btn disapprove"
						href="updateStatusEnum.jsp?eID=<%=rs1.getInt(1)%>&status=Disapproved">Disapprove</a>
					</td>
					<td class="action-buttons-cell"><a class="btn delete"
						href="DeleteEnum.jsp?eID=<%=rs1.getInt(1)%>">Delete</a></td>
				</tr>
				<%
					}
					} catch (Exception e) {
						e.printStackTrace();
						response.sendRedirect("errorAdmin.html");
					}
				%>
			</tbody>
		</table>
	</div>

	<div class="back-link-container">
		<a href="04_adminDashboard.html" class="back-link"> <i
			class="fas fa-arrow-left"></i> Back to Dashboard
		</a>
	</div>
</body>
</html>
