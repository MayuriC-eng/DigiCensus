<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import = "java.sql.*" %>
<%@page import = "dimple.r3sys.advanceProject.PogoClass1" %>
<%@page import = "dimple.r3sys.Connection_dbcon.ConnectionDB" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
 <%
    try
    {
     
      String eID = request.getParameter("eID");	
      String status = request.getParameter("status");	 
      
      Connection con = ConnectionDB.getConnected();
      
      PreparedStatement ps = con.prepareStatement("update enumerator set status = ? where eID = ?");
      ps.setString(1, status);
      ps.setString(2, eID);
      int i = ps.executeUpdate();
      if(i>0)
      {  
         response.sendRedirect("ApproveEnum.jsp");
      }
      else
      {
          response.sendRedirect("error.html");

      }
    }
    
    catch(Exception e)
    {
    	e.printStackTrace();
    	response.sendRedirect("error.html");
    }
    %>
   

</body>
</html>