<%@ page contentType="text/html; charset=utf-8" language="java" import="java.sql.*" errorPage="" %>
<%@page import ="dbconnection.Dbconnection"%>
<style type="text/css">
    body {
        background-image: url(shopimage.jpg);
        background-repeat: repeat-x;
    }
</style>
<%
    Connection con = null;
    PreparedStatement pstmtSelect = null;
    PreparedStatement pstmtInsert = null;
    ResultSet rs = null;
    try {
        String email = (String) session.getAttribute("emailid");
        if (email == null || email.trim().isEmpty()) {
            out.println("<script> alert('Please login first to add items to cart.'); window.location='gsignin.jsp'; </script>");
            return;
        }

        String productIdParam = request.getParameter("id");
        if (productIdParam == null || productIdParam.trim().isEmpty()) {
            out.println("<script> alert('Invalid Product ID'); window.location='index.jsp'; </script>");
            return;
        }
        String t1 = productIdParam.trim();

        con = Dbconnection.getConnection();

        String s1 = "", s2 = "", s3 = "", s4 = "", s5 = "";

        pstmtSelect = con.prepareStatement("select * from product where pid = ?");
        pstmtSelect.setString(1, t1);
        rs = pstmtSelect.executeQuery();

        if (rs.next()) {
            s1 = rs.getString("pid");
            s2 = rs.getString("pdesc");
            s3 = rs.getString("rate");
            s4 = rs.getString("pic");
            s5 = rs.getString("gst");
        }

        pstmtInsert = con.prepareStatement("insert into carttemp(pid, pdesc, rate, pic, gst, emailid, statu, productid) values(?,?,?,?,?,?,?,?)");
        pstmtInsert.setString(1, s1);
        pstmtInsert.setString(2, s2);
        pstmtInsert.setString(3, s3);
        pstmtInsert.setString(4, s4);
        pstmtInsert.setString(5, s5);
        pstmtInsert.setString(6, email);
        pstmtInsert.setString(7, "Not Paid");
        pstmtInsert.setString(8, t1);        
        session.setAttribute("productid", t1);		

        pstmtInsert.executeUpdate();

        out.println("<script> alert('Added successfully');window.location='Showmycart.jsp'; </script>");
        out.println("<br><br><br><h1><a href=index.jsp>Return to Cart</a></h1>");

    } catch (Exception e) {
        out.println("Exception occured: " + e);
    } finally {
        if (rs != null) { try { rs.close(); } catch (Exception e) {} }
        if (pstmtSelect != null) { try { pstmtSelect.close(); } catch (Exception e) {} }
        if (pstmtInsert != null) { try { pstmtInsert.close(); } catch (Exception e) {} }
        if (con != null) { try { con.close(); } catch (Exception e) {} }
    }
%>