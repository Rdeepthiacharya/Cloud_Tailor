<%@ page contentType="text/html; charset=utf-8" language="java"
	import="java.sql.*" errorPage=""%>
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
				String headerPage = (session.getAttribute("emailid") != null) ? "userheader.jsp" : "mainheader.jsp";
			%>
			<jsp:include page="<%=headerPage%>"></jsp:include>
		</header>
<br><br><br>

     <div class="container">
		<div class="section_heading text-center">
			<h2>Upcycling</h2>
		</div>
		<div class="line"></div>
			<div class="row karl-new-arrivals">
				<div class="product-grid"
					style=" height: 400px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled1.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 400px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled2.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 350px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled6.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 350px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled3.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 350px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled5.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 350px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled4.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 350px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled7.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
				<div class="product-grid"
					style=" height: 550px; width: 250px;">
					<div class="product-image">
						<img src="images/upcycled8.jpg" alt="Product image" />
					</div>
					<h4></h4>
				</div>
			</div>
		</div><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
			
			<div class="frame">
				<a href="custom.jsp" class="custom-btn btn-5"><strong>Order Now</strong></a>
			</div><br><br><br><br>
		
		<div class="container">
			<div class="section_heading text-center">
				<h2>Customized Dress</h2>
			</div>
			<div class="line"></div>
			<div class="row karl-new-arrivals">
				<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus1.jpg" alt="Product image" />
					</div>
					<h4>Ready to wear sari</h4>
				</div>
				<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus2.jpg" alt="Product image" />
					</div>
					<h4>Dhoti Pant Set</h4>
				</div>
				<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus3.jpg" alt="Product image" />
					</div>
					<h4>Dress</h4>
				</div>
			
					<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus5.jpg" alt="Product image" />
					</div>
					<h4>Anarkali Set</h4>
				</div>
				<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus6.jpg" alt="Product image" />
					</div>
					<h4>Double Layered Suit Set</h4>
				</div>
				<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus7.jpg" alt="Product image" />
					</div>
					<h4>Lehenga Set</h4>
				</div>
					<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus4.jpg" alt="Product image" />
					</div>
					<h4>Jumpsuit</h4>
				</div>
				<div class="product-grid"
					style=" height: 460px; width: 250px;">
					<div class="product-image">
						<img src="images/cus8.jpg" alt="Product image" />
					</div>
					<h4>Anarkali Suit</h4>
				</div></div></div>
	<br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
		
		<div class="frame">
				<a href="custom.jsp" class="custom-btn btn-5"><strong>Order Now</strong></a>
			</div><br><br><br><br>
			
		<div class="container">
			<div class="section_heading text-center">
				<h2>Accessories</h2>
			</div>
			<div class="line"></div>
			<div class="row karl-new-arrivals" data-wow-delay="0.2s">
				<div class="product-grid"
					style=" height: 500px; width: 250px;">
					<div class="product-image">
						<img src="images/hb.jpg" alt="Product image" />
					</div>
					<h4> hairband</h4>
				</div>
				<div class="product-grid"
					style=" height: 500px; width: 250px;">
					<div class="product-image">
						<img src="images/scr.jpg" alt="Product image" />
					</div>
					<h4>Scrunchies </h4>
				</div>
				<div class="product-grid"
					style=" height: 500px; width: 250px;">
					<div class="product-image">
						<img src="images/hairc.jpg" alt="Product image" />
					</div>
					<h4> hair cilp </h4>
				</div>
				<div class="product-grid"
					style="height: 500px; width: 250px;">
					<div class="product-image">
						<img src="images/belt.jpg" alt="Product image" />
					</div>
					<h4> belt</h4>
				</div></div><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br>
				
			<div class="frame">
				<a href="custom.jsp" class="custom-btn btn-5"><strong>Order Now</strong></a>
			</div>
		</div>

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