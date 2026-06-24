<%@ page contentType="text/html; charset=utf-8" language="java"
	import="java.sql.*,java.util.*" errorPage=""%>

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

		<div align="center">
			<div class="section_heading text-center">
				<h2>ORDER SUMMARY</h2>
			</div></div>
		<form id="form1" name="form1" method="post" action="">
			<div class="form-field">
				<label class="style1">Invoice No.</label>
				<input type="text" readonly value="<%= session.getAttribute("bb") %>" />
			</div>

			<div class="form-field">
				<label class="style1">Invoice Date</label>
				<input type="text" readonly value="<%= session.getAttribute("dt") %>" />
			</div>
			
			<div class="form-field36">
				<label class="style1">Product ID</label>
				<input type="text" readonly value="<%= session.getAttribute("pi") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">Product Name</label>
				<input type="text" readonly value="<%= session.getAttribute("pin") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">Email ID</label>
				<input type="text" readonly value="<%= session.getAttribute("emailid") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">Full Name</label>
				<input type="text" readonly value="<%= session.getAttribute("fname") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">Address</label>
				<input type="text" readonly value="<%= session.getAttribute("addr") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">Phone No</label>
				<input type="text" readonly value="<%= session.getAttribute("mobile") %>" />
			</div>
			
			<div class="form-field36">
				<label class="style1">Date of Delivery</label>
				<input type="text" readonly value="<%= session.getAttribute("dt1") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">Total</label>
				<input type="text" readonly value="<%= session.getAttribute("ff") %>" />
			</div>
			
			<div class="form-field">
				<label class="style1">No of Items</label>
				<input type="text" readonly value="<%= session.getAttribute("kk") %>" />
			</div>
			<div align="center">
				<button class="custom-btn btn-5" onclick="window.print()">Print</button>
			</div>
		</form>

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