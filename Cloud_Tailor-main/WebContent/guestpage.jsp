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
			<jsp:include page="userheader.jsp"></jsp:include>
		</header>

			<div class="section_heading text-center">
			<h2>SHOP NOW</h2>
		</div>

		<div class="wrapper1">
			<div class="cols">
				<div class="col">
					<div class="container1">
						<div class="front"
							style="background-image: url('images/lehanga44.jpg')">
							<div class="inner">
								<p>Women Fashion</p>
								<span>Ethinc Wear</span>
							</div>
						</div>
						<div class="back"
							style="background-image: url('images/lehanga44.jpg')">
							<div class="inner">
								<a href="ethnicwear.jsp" class="btn karl-btn">Check Collection</a>
							</div>
						</div>
					</div>
				</div>
				<div class="col">
					<div class="container1">
						<div class="front"
							style="background-image: url('images/partyw4.jpg')">
							<div class="inner">
								<p>Women Fashion</p>
								<span>Party Wear</span>
							</div>
						</div>
						<div class="back"
							style="background-image: url('images/partyw4.jpg')">
							<div class="inner">
								<a href="partywear.jsp" class="btn karl-btn">Check Collection</a>
							</div>
						</div>
					</div>
				</div>
				<div class="col">
					<div class="container1">
						<div class="front"
							style="background-image: url('images/partydress24.jpg')">
							<div class="inner">
								<p>Women Fashion</p>
								<span>Casual Wear</span>
							</div>
						</div>
						<div class="back"
							style="background-image: url('images/partydress24.jpg')">
							<div class="inner">
								<a href="casualwear.jsp" class="btn karl-btn">Check Collection</a>
							</div>
						</div>
					</div>
				</div>
				<div class="col">
					<div class="container1">
						<div class="front"
							style="background-image: url('images/rent9.jpg')">
							<div class="inner">
								<p>Women Fashion</p>
								<span>Rental Dress</span>
							</div>
						</div>
						<div class="back"
							style="background-image: url('images/rent9.jpg')">
							<div class="inner">
								<a href="rentaldress.jsp" class="btn karl-btn">Check Collection</a>
							</div>
						</div>
					</div>
				</div>
				<div class="col">
					<div class="container1">
						<div class="front"
							style="background-image: url('images/upcycled9.jpg')">
							<div class="inner">
								<p>Women Fashion</p>
								<span>Customized Products</span>
							</div>
						</div>
						<div class="back"
							style="background-image: url('images/upcycled9.jpg')">
							<div class="inner">
								<a href="customized.jsp" class="btn karl-btn">Check Collection</a>
							</div>
						</div>
					</div>
				</div>	
			</div>
		</div>
		<br>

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