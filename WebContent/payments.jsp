<%@page import="java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="dbconnection.SendMail"%>
<%@page import="dbconnection.Dbconnection"%>
<%@page import="java.sql.*,java.util.*,java.io.*,javax.servlet.http.Cookie"%>
<%@ page contentType="text/html; charset=utf-8" language="java" errorPage=""%>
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
<%!
double gsttotal=0;
%>
		<div align="center">
			<div class="section_heading text-center">
				<h2>PAYMENT DETAIL</h2>
			</div>
			<%
			Connection con = Dbconnection.getConnection();
			Statement stmt = con.createStatement();
			ResultSet rs;
			gsttotal = Double.parseDouble(session.getAttribute("gsttotal").toString());
			int cnt = 1000;
			rs = stmt.executeQuery("select * from payment2");

			while (rs.next()) {
				cnt++;
			}
			rs.close();
			String s = String.valueOf(cnt);
			Cookie inv = new Cookie("invno", s);
			inv.setMaxAge(1200);
			response.addCookie(inv);

			Calendar calendar = Calendar.getInstance();
			java.util.Date trialTime = new java.util.Date();
			calendar.setTime(trialTime);

			int year = calendar.get(Calendar.YEAR);
			int month = 1 + calendar.get(Calendar.MONTH);

			int dayofmonth = calendar.get(Calendar.DAY_OF_MONTH);
			int dayofmonth1 = calendar.get(Calendar.DAY_OF_MONTH);
			dayofmonth1 = dayofmonth1 + 5;
			String date = month + "/" + dayofmonth + "/" + year;

			String dot = "", dot1 = "";

			int hour = calendar.get(Calendar.HOUR_OF_DAY);
			int min = calendar.get(Calendar.MINUTE);

			dot = dot + " " + hour + ":" + min;

			date = month + "/" + dayofmonth + "/" + year + "  " + dot;
			dot1 = month + "/" + dayofmonth1 + "/" + year + "  " + dot;
			session.setAttribute("dt", date);
			session.setAttribute("dt1", dot1);

			String s1 = request.getParameter("no");
			String s8 = request.getParameter("pid");
			String s9 = request.getParameter("pname");
			String s2 = request.getParameter("total");
			String s4 = request.getParameter("finalamt");

			if (s1 != null) {
				Cookie noitm = new Cookie("noofitems", s1);
				noitm.setMaxAge(1200);
				response.addCookie(noitm);
			}
			if (s8 != null) {
				Cookie prd = new Cookie("prodid", s8);
				prd.setMaxAge(1200);
				response.addCookie(prd);
			}
			if (s9 != null) {
				String encodedS9 = java.net.URLEncoder.encode(s9, "UTF-8");
				Cookie pn = new Cookie("pronam", encodedS9);
				pn.setMaxAge(1200);
				response.addCookie(pn);
			}
			if (s2 != null) {
				Cookie totb = new Cookie("totalbill", s2);
				totb.setMaxAge(1200);
				response.addCookie(totb);
			}
			if (s4 != null) {
				Cookie ttamt = new Cookie("finalbill", s4);
				ttamt.setMaxAge(1200);
				response.addCookie(ttamt);
			}

			Cookie[] cookies = request.getCookies();
			if (s1 == null && cookies != null) {
				for (Cookie c : cookies) {
					if (c.getName().equals("noofitems")) s1 = c.getValue();
					if (c.getName().equals("prodid")) s8 = c.getValue();
					if (c.getName().equals("pronam")) s9 = java.net.URLDecoder.decode(c.getValue(), "UTF-8");
					if (c.getName().equals("totalbill")) s2 = c.getValue();
					if (c.getName().equals("finalbill")) s4 = c.getValue();
				}
			}
			%>
			<form id="form1" name="form1" method="post" action="">
				<div class="form-field">
					<label class="style1" >Invoice No.</label>
					<input type="text" name="textfield3" readonly value="<%= s %>" />
				</div>
				<div class="form-field">
					<label class="style1" >Invoice Date</label>
					<input type="text" readonly value="<%= date %>" />
				</div>
				<div class="form-field">
					<label class="style1" >No. of Items</label>
					<input type="text" readonly value="<%= s1 %>" />
				</div>
				<div class="form-field36">
					<label class="style1" >Product ID</label>
					<input type="text" readonly value="<%= s8 %>" />
				</div>
				<div class="form-field">
					<label class="style1" >Product Name</label>
					<input type="text" readonly value="<%= s9 %>" />
				</div>
				<div class="form-field">
					<label class="style1" >Total</label>
					<input type="text" readonly value="<%= s2 %>" />
				</div>
				<div class="form-field">
					<label class="style1">GST</label>
					<input type="text" readonly value="<%= Math.round(gsttotal) %>" />
				</div>
				<div class="form-field">
					<label class="style1" >Mode</label>
					<select name="select">
						<option value="cash on delivery">Cash on delivery</option>
					</select>
				</div>
				<div class="form-field36">
					<label class="style1" >Date of Delivery</label>
					<input type="text" name="textfield2" value="" />
				</div>
				<div class="form-field">
					<label class="style1" >Grand Total</label>
					<input type="text" readonly value="<%= s4 %>" />
				</div>
				<br>
				<div align="center">
					<input name="Submit" class="btn karl-btn" type="submit" id="Submit" value="Place Order" />
				</div>
			</form>
			<p align="center">&nbsp;</p>
			<p align="center">
				<%
					if (request.getParameter("Submit") != null)

					{
						try {
							String t1 = " ", t2 = "", t3 = "", t4 = "", t5 = "",t6 = "",t8 = "",t9 = "";

							Cookie cookies1[] = request.getCookies();
							Cookie cookie1;

							for (int i = 0; i < cookies1.length; i++) {
								cookie1 = cookies1[i];
								if (cookie1.getName().equals("invno"))
									t1 = cookies1[i].getValue();
								if (cookie1.getName().equals("noofitems"))
									t2 = cookies1[i].getValue();
								session.setAttribute("kk", t2);
								if (cookie1.getName().equals("totalbill"))
									t3 = cookies1[i].getValue();
							
								if (cookie1.getName().equals("finalbill"))
									t6 = cookies1[i].getValue();
								session.setAttribute("ff", t6);
								if (cookie1.getName().equals("prodid"))
									t8 = cookies1[i].getValue();
								session.setAttribute("pi", t8);
								if (cookie1.getName().equals("pronam"))
									t9 = java.net.URLDecoder.decode(cookies1[i].getValue(), "UTF-8");
								session.setAttribute("pin", t9);
							}

							String t43 = request.getParameter("textfield3").trim();
							t4 = request.getParameter("select").trim();
							t5 = request.getParameter("textfield2").trim();

							String e = (String) session.getAttribute("emailid");
							String n = (String) session.getAttribute("fname");
							String ad = (String) session.getAttribute("addr");
							String m = (String) session.getAttribute("mobile");
							String dt = (String) session.getAttribute("dt");
							String productid = (String) session.getAttribute("productid");
							String pi = (String) session.getAttribute("productid");
							PreparedStatement pstmt = con.prepareStatement(
									"insert into payment2(billno, famt, emailid, fullname, addr, ph, status, productid,bdate) values(?,?,?,?,?,?,?,?,now())");

							pstmt.setString(1, t43);
							session.setAttribute("bb", t43);
							pstmt.setString(2, t6);
							
							pstmt.setString(3, e);
							pstmt.setString(4, n);
							pstmt.setString(5, ad);
							pstmt.setString(6, m);
							pstmt.setString(7, "Ordered");
							pstmt.setString(8, t8);
							pstmt.executeUpdate();

							pstmt.close();

							PreparedStatement pstmt1 = con.prepareStatement("delete from carttemp");
							pstmt1.executeUpdate();
							pstmt1.close();
							String sql = "update product set stock = stock-1 where pid = '" + productid + "'";
							PreparedStatement pstmt2 = con.prepareStatement(sql);
							pstmt2.executeUpdate();
							pstmt2.close();
							con.close();

							Date date1 = new Date();
							SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
							String today = sdf.format(date1);

							Random rand = new Random();
							int otp = rand.nextInt(900000) + 100000;
							session.setAttribute("otp",otp); 
							
							Calendar cal = Calendar.getInstance();
							try {
								cal.setTime(sdf.parse(today));
							} catch (ParseException ex) {
								ex.printStackTrace();
							}

							cal.add(Calendar.DATE, 5);
							String dateAfter = sdf.format(cal.getTime());
							String subject = "Your Order Has Been Successfully Placed!";
							String body = " Dear "+n+"\n\nWe just want to let you know that your order of product "+t9+" has been successfully placed.\nYour total Bill Amount comes to " + t6
									+ "\nWe are delighted to inform you that your order will be delivered to you on "
									+ dateAfter
									+ "\n\nIn order to ensure the security of your purchase, we have sent you a One-Time Password (OTP) in this email. The OTP is "
									+ otp
									+ ". Please use this to confirm your order.\n\nThank you for choosing us for your purchase !\n\nWe hope to serve you again soon.\n\nThank you,\nTHREADED HEAVENS.";
							
							SendMail obj = new SendMail();
							obj.sendEmail(e, subject, body);
							out.println("<h1><a href=payments2.jsp>Proceed to Bill Generate</a></h1>");

						} catch (Exception e) {
							out.println("Exception occured" + e);
						}

					}
				%>
			</p>
	</div>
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