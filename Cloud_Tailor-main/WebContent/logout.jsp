<%@ page contentType="text/html; charset=utf-8" language="java" %>
<%
    if (session != null) {
        session.invalidate();
    }
    response.sendRedirect("index.jsp");
%>
