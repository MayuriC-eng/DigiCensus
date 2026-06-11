<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import = "dimple.r3sys.Connection_dbcon.ConnectionDB" %>
<%@page import = "dimple.r3sys.advanceProject.PogoClass1" %>
<%@page import = "java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Disapproved Enumerator Details</title>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
<style>
        :root {
            --soft-blue-bg: #E0F2F7; /* Lightest blue for background */
            --medium-blue-card: #CDE7F0; /* Slightly darker blue for table background */
            --dark-blue-text: #364F6B; /* Deep blue for primary text/headers */
            --accent-blue-button: #7DB0E0; /* A soft, gentle vibrant blue for buttons */
            --hover-blue-button: #639CCF; /* Darker blue on button hover */
            --input-border: #A8D1E0; /* Border color for inputs */
            --shadow-color: rgba(54, 79, 107, 0.2); /* Soft shadow from dark blue */
            --disapprove-red: #E74C3C; /* Red for disapprove */
            --disapprove-hover: #C0392B; /* Darker red on hover */
            --delete-red: #D32F2F; /* Stronger red for delete */
            --delete-hover: #B71C1C; /* Even stronger red on delete hover */
        }

        body {
            font-family: 'Montserrat', sans-serif;
            background-color: var(--soft-blue-bg);
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
            box-sizing: border-box;
            overflow-x: hidden;
            color: var(--dark-blue-text);
        }

        .dashboard-header {
            width: 100%;
            max-width: 1000px; /* Match table max-width */
            text-align: center;
            margin-bottom: 30px;
            padding: 20px;
            background-color: var(--medium-blue-card);
            border-radius: 15px;
            box-shadow: 0 8px 25px var(--shadow-color);
            border: 1px solid rgba(255, 255, 255, 0.5);
        }

        .dashboard-header h1 {
            color: var(--dark-blue-text);
            font-family: 'Playfair Display', serif;
            font-size: 2.5em;
            margin: 0;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.05);
        }

        .table-container {
            width: 100%;
            max-width: 1000px;
            background-color: var(--medium-blue-card);
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 8px 25px var(--shadow-color);
            border: 1px solid rgba(255, 255, 255, 0.5);
            overflow-x: auto; /* Enable horizontal scrolling for small screens */
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 0; /* Remove default table margin */
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid var(--input-border); /* Softer border */
        }

        thead th {
            background-color: var(--accent-blue-button);
            color: white;
            font-weight: 600;
            position: sticky; /* Make header sticky for scrolling */
            top: 0;
            z-index: 10;
        }

        /* Rounded corners for header */
        thead tr:first-child th:first-child {
            border-top-left-radius: 10px;
        }
        thead tr:first-child th:last-child {
            border-top-right-radius: 10px;
        }


        tbody tr:last-child td {
            border-bottom: none;
        }

        tbody tr:nth-child(even) {
            background-color: rgba(255, 255, 255, 0.2); /* Subtle stripe */
        }

        tbody tr:hover {
            background-color: rgba(125, 176, 224, 0.2); /* Light hover effect */
            transition: background-color 0.3s ease;
        }

        .action-buttons-cell {
            white-space: nowrap; /* Prevent buttons from wrapping */
        }

        .btn {
            display: inline-block;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 500;
            margin-right: 8px; /* Space between buttons */
            transition: background-color 0.3s ease, transform 0.2s ease, box-shadow 0.3s ease;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .btn.disapprove {
            background-color: var(--disapprove-red);
            color: white;
        }

        .btn.disapprove:hover {
            background-color: var(--disapprove-hover);
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .btn.delete {
            background-color: var(--delete-red);
            color: white;
        }

        .btn.delete:hover {
            background-color: var(--delete-hover);
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .back-link-container {
            width: 100%;
            max-width: 1000px;
            text-align: left;
            margin-top: 20px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            color: var(--dark-blue-text);
            text-decoration: none;
            font-weight: 500;
            padding: 10px 15px;
            border-radius: 8px;
            background-color: rgba(255, 255, 255, 0.6);
            border: 1px solid var(--input-border);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .back-link i {
            margin-right: 8px;
            font-size: 1.1em;
        }

        .back-link:hover {
            background-color: var(--hover-blue-button);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
            border-color: var(--hover-blue-button);
        }

        .no-data-message {
            text-align: center;
            padding: 40px 20px;
            background-color: rgba(255, 255, 255, 0.5);
            border-radius: 10px;
            margin-top: 30px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            color: var(--dark-blue-text);
        }

        .no-data-message h1 {
            font-size: 1.8em;
            margin: 0;
            font-family: 'Montserrat', sans-serif;
            font-weight: 600;
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            body {
                padding: 15px;
            }
            .dashboard-header,
            .table-container,
            .back-link-container {
                border-radius: 10px;
                padding: 15px;
            }
            .dashboard-header h1 {
                font-size: 2em;
            }
            th, td {
                padding: 10px;
                font-size: 0.9em;
            }
            .btn {
                padding: 6px 10px;
                font-size: 0.9em;
                margin-right: 5px;
            }
            .back-link {
                padding: 8px 12px;
                font-size: 0.95em;
            }
            .back-link i {
                font-size: 1em;
            }
            .no-data-message {
                padding: 30px 15px;
            }
            .no-data-message h1 {
                font-size: 1.5em;
            }
        }

        @media (max-width: 480px) {
            .dashboard-header h1 {
                font-size: 1.8em;
            }
            th, td {
                padding: 8px;
                font-size: 0.85em;
            }
            .btn {
                display: block; /* Stack buttons vertically */
                margin-bottom: 5px;
                margin-right: 0;
            }
            .action-buttons-cell {
                padding-left: 0; /* Adjust padding if needed */
            }
            .no-data-message {
                padding: 20px 10px;
            }
            .no-data-message h1 {
                font-size: 1.3em;
            }
        }
</style>
</head>
<body>
    <div class="dashboard-header">
        <h1>Disapproved Enumerator Details</h1>
    </div>

    <div class="table-container">
        <table>
            
                <%
                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs1 = null;
                try
                {
                    int flag = 0;
                    con = ConnectionDB.getConnected();
                    
                    ps = con.prepareStatement("select * from enumerator where status = 'Disapproved' ");
                    rs1 = ps.executeQuery();
                    System.out.println("Stage 1: Successfully executed query."); 
                    while(rs1.next())
                    {   
                        if(flag == 0) // This block creates a new table header and body *inside* the existing tbody
                        {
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
                                        <th>Status</th>
                                </thead>
                                <tbody>
                        <%  
                            flag++;
                        }
                        String name = rs1.getString(2);
                        String contact = rs1.getString(3);
                        String zone = rs1.getString(4);
                        String email = rs1.getString(5);
                        String dateOfRegister = rs1.getString(8);   
                        String status = rs1.getString(7);           
                %>
                                <tr>
                                    <td><%= rs1.getInt(1) %></td>
                                    <td><%= name %></td>
                                    <td><%= contact %></td>
                                    <td><%= zone %></td>
                                    <td><%= email %></td>
                                    <td><%= dateOfRegister %></td>
                                    <td><%= status %></td>
                                    
                                </tr>
                <%  
                    }
                    if(flag == 0) // If flag is still 0, no disapproved enumerators were found
                    {
                    %>
                        </tbody>
                        </table>
                        <div class="no-data-message">
                            <h1>NO Disapproved ENUMERATOR..!!</h1>
                        </div>
                    <%      
                    }
                    // Closing the inner table body and table if they were opened
                    // This closing is technically incorrect if the outer table's tbody is still open,
                    // but it's part of the original logic to conditionally close.
                    if (flag > 0) {
                        %>
                        </tbody>
                        </table>
                        <%
                    }
                }
                catch(Exception e)
                {
                    e.printStackTrace();
                    out.println("<p style='text-align: center; color: red;'>An error occurred: " + e.getMessage() + "</p>");
                    response.sendRedirect("errorAdmin.html");
                }
                finally {
                    // Close resources in a finally block
                    try { if (rs1 != null) rs1.close(); } catch (SQLException e) { e.printStackTrace(); }
                    try { if (ps != null) ps.close(); } catch (SQLException e) { e.printStackTrace(); }
                    try { if (con != null) con.close(); } catch (SQLException e) { e.printStackTrace(); }
                }
                %>
            </tbody>
        </table>
    </div>

    <div class="back-link-container">
        <a href="04_adminDashboard.html" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
    </div>
</body>
</html>