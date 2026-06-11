<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import = "dimple.r3sys.Connection_dbcon.ConnectionDB" %>
<%@page import = "dimple.r3sys.advanceProject.PogoClass1" %>
<%@page import = "java.sql.*" %>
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
      Connection con = ConnectionDB.getConnected();
      
      PreparedStatement ps = con.prepareStatement("delete from enumerator where eID=?");
      ps.setString(1, eID);
      int i = ps.executeUpdate();
      if(i>0)
      {  
         response.sendRedirect("ViewEnumerators.jsp");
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