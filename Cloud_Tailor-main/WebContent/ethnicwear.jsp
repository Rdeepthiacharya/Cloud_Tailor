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
	<div id="wrapper">
		<header class="header_area">
			<%
				String headerPage = "mainheader.jsp";
				if (session.getAttribute("user") != null) {
					headerPage = "adminheader.jsp";
				} else if (session.getAttribute("emailid") != null) {
					headerPage = "userheader.jsp";
				}
			%>
			<jsp:include page="<%=headerPage%>"></jsp:include>
		</header>

		<section class="new_arrivals_area section_padding_100_0 clearfix">
			<div class="container">
				<div class="row">
					<div class="col-12">
						<div class="section_heading text-center">
							<h2>Ethnic Wear</h2>
						</div>
					</div>

					<%
						try {

							Connection con = Dbconnection.getConnection();
							Statement stmt = con.createStatement();
							ResultSet rs;
							ResultSetMetaData rmd;
					%>

					<%
						stmt = con.createStatement();
							rs = stmt.executeQuery("SELECT * FROM product where category='ethnicwear' and stock>0");
							String id = "";
							while (rs.next()) {
								 id=rs.getString("pid");
					%>

					<!-- gallery Item Start -->
					<div
						class="col-12 col-sm-6 col-md-4 single_gallery_item women wow fadeInUpBig"
						data-wow-delay="0.2s">
						<div class="product-img">
							<img src='images/<%=rs.getString(4)%>' alt="Product Image">
						</div>
						<div class="product-description">
							<br> <h5><b class="filename"><wbr><%=rs.getString(2)%></b></h5>
							<h5 class="product-price">
								Available Size :
								<%=rs.getString("size")%></h5>
							<h5 class="product-price">
								Available Stock :
								<%=rs.getString("stock")%></h5>
							<h5 class="product-price">
								Price :
								₹<%=rs.getString("rate")%></h5>
							<div class="frame">
								<a href='addcart.jsp?id=<%=rs.getString(1)%>' class="custom-btn btn-5">ADD TO CART</a>
							</div>
						</div>
					</div>

					<%
						}
							rs.close();
							stmt.close();
							con.close();
						} catch (Exception e) {
							out.println(e);
						}
					%>
				</div>
			</div>
		</section>
		<footer class="footer_area">
			<jsp:include page="footer.jsp"></jsp:include>
		</footer>
	</div>

	<script src="js/jquery/jquery-2.2.4.min.js"></script>
	<script src="js/bootstrap.min.js"></script>
	<script src="js/plugins.js"></script>
	<script src="js/active.js"></script>
	<script type="text/javascript">
	var arr = document.getElementsByClassName('filename');
	for(var i = 0; i < arr.length; i++) {
	  arr[i].innerHTML = arr[i].innerHTML.replace(/_/g, '_<wbr/>');
	}
	</script>
</body>
</html>