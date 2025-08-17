<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    session.invalidate();  // Ends the session and clears all attributes
    response.sendRedirect("index.jsp");  // Redirect to login page
%>


