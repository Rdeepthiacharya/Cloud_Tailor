<%@ page contentType="text/html; charset=utf-8" language="java"
	import="java.sql.*" errorPage=""%>
<%@page import="dbconnection.Dbconnection"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Cloud Tailor</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="">
<link rel="icon" type="image/x-icon" href="img/favicon.ico">
<link rel="stylesheet" href="css/core-style.css">
<link rel="stylesheet" href="css/stylefinal.css">
<link rel="stylesheet" href="css/responsive.css">
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css">
</head>
<body>
		<section class="main-content">
			<form id="form1" name="form1" method="post" action="">
				<table>
					<tr>
						<td scope="col">
							<div align="center">
								<%
									try {
										String s = request.getParameter("d").trim();

										Connection con = Dbconnection.getConnection();
										Statement stmt = con.createStatement();
						
										String s1 = "delete from carttemp where pid=" + "'" + s + "'";
										stmt.executeUpdate(s1);
										stmt.close();

										con.close();
										out.println("<script> alert('deleted successfully');window.location='Showmycart.jsp';</script>");
										out.println("<br><br><br><h1><a href=Showmycart.jsp>Return to Cart</a></h1>");

									} catch (Exception e) {
										out.println(e);
									}
								%>
							</div></td>
					</tr>
				</table>
			</form>
		</section>
		<footer class="footer_area">
			<jsp:include page="footer.jsp"></jsp:include>
		</footer>
	</div>

	<script src="js/jquery/jquery-2.2.4.min.js"></script>
	<script src="js/bootstrap.min.js"></script>
	<script src="js/plugins.js"></script>
	<script src="js/active.js"></script>
</body>
</html>