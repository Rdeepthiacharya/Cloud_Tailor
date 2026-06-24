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
	<div class="main_header_area ">
		<div class="row h-100">
			<div class="col-12 d-md-flex justify-content-between">
				<div class="header-social-area">
					<!-- Logo Area -->
					<div class="top_logo">
						<a href="index.jsp"><img src="img/logot.png" alt="" style="max-width: 120px; height: auto;"></a>
					</div>
				</div>
				<!-- Menu Area -->
				<div class="main-menu-area">
					<nav class="navbar navbar-expand-lg align-items-start ">
						<button class="navbar-toggler" type="button"
							data-toggle="collapse" data-target="#karl-navbar"
							aria-controls="karl-navbar" aria-expanded="false"
							aria-label="Toggle navigation">
							<span class="navbar-toggler-icon"><i
								class="fa-solid fa-bars"></i></span>
						</button>

						<div class="collapse navbar-collapse align-items-start collapse"
							id="karl-navbar">
							<ul class="navbar-nav animated" id="nav">
								<li class="nav-item active"><a class="nav-link"
									href="adminpage.jsp">Home</a></li>
								<li class="nav-item dropdown"><a
									class="nav-link dropdown-toggle" href="#" id="karlDropdown"
									role="button" data-toggle="dropdown" aria-haspopup="true"
									aria-expanded="false">Product</a>

									<div class="dropdown">

										<div class="dropdown-content">
											<a class="nav-link" href="ethnicwear.jsp">Ethnic wear</a> <a
												class="nav-link" href="partywear.jsp">Party wear</a> <a
												class="nav-link" href="casualwear.jsp">Casual wear</a> <a
												class="nav-link" href="rentaldress.jsp">Rental dress</a> <a
												class="nav-link" href="customized.jsp">Customized
												Products</a>
										</div>
									</div></li>

								<li class="nav-item"><a class="nav-link"
									href="aproduct.jsp">Add Product</a></li>
								<li class="nav-item"><a class="nav-link"
									href="eproduct.jsp">Edit Product</a></li>
								<li class="nav-item"><a class="nav-link" href="history.jsp">Payment
										History</a></li>
								<li class="nav-item"><a class="nav-link"
									href="dispatch.jsp">Dispatch Orders </a></li>
								<li class="nav-item"><a class="nav-link" href="vorders.jsp">Customized
										orders </a></li>
								<li class="nav-item"><a class="nav-link"
									href="feedbackview.jsp">View Feedback</a></li>
								<li class="nav-item"><a class="nav-link" href="logout.jsp">Signout</a></li>
							</ul>
						</div>
					</nav>
				</div>
			</div>
		</div>
	</div>
	<section class="top-discount-area d-md-flex align-items-center">
		<div class="single-discount-area">
			<h5>Quality Product</h5>
		</div>
		<div class="single-discount-area">
			<h5>FREE SHIPPING &amp; RETURNS</h5>
		</div>
		<div class="single-discount-area">
			<h5>24/7 LIVE SUPPORT</h5>
		</div>
	</section>
	<script src="js/jquery/jquery-2.2.4.min.js"></script>
	<script src="js/bootstrap.min.js"></script>
	<script src="js/plugins.js"></script>
	<script src="js/active.js"></script>
</body>
</html>