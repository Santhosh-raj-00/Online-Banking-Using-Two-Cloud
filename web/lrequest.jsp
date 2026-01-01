<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.Date" %>
<html lang="en">
<head>
<title>Two-Cloud Secure Database For Financial Sector With Privacy Preserving</title><!-- custom-theme -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="keywords" content="Funding Responsive web template, Bootstrap Web Templates, Flat Web Templates, Android Compatible web template, 
Smartphone Compatible web template, free webdesigns for Nokia, Samsung, LG, SonyEricsson, Motorola web design" />
<script type="application/x-javascript"> addEventListener("load", function() { setTimeout(hideURLbar, 0); }, false);
		function hideURLbar(){ window.scrollTo(0,1); } </script>
<!-- //custom-theme -->
<link href="css/bootstrap.css" rel="stylesheet" type="text/css" media="all" />
<link href="css/style.css" rel="stylesheet" type="text/css" media="all" />
<!-- font-awesome-icons -->
<link href="css/font-awesome.css" rel="stylesheet"> 
<link href="//fonts.googleapis.com/css?family=Source+Sans+Pro:300,300i,400,400i,600,600i,700,900" rel="stylesheet">

</head>
<style>
    .table > thead > tr > th, .table > tbody > tr > th, .table > tfoot > tr > th, .table > thead > tr > td, .table > tbody > tr > td, .table > tfoot > tr > td {
	font-size: 1.0em;
	color: #080808;
	border-top: none !important;
}
</style>
<body>
<!-- banner -->
<div class="header">
		
		<div class="w3layouts_header_right">
			<div class="agileits-social top_content">
					<ul>
							<li><a href="#"><i class="fa fa-facebook"></i></a></li>
							<li><a href="#"><i class="fa fa-twitter"></i></a></li>
							<li><a href="#"><i class="fa fa-rss"></i></a></li>
							<li><a href="#"><i class="fa fa-vk"></i></a></li>
						</ul>
				</div>
		</div>
		<div class="w3layouts_header_left">
			<ul>
					<li><a href="#" data-toggle="modal" data-target="#myModal2"><i class="fa fa-user" aria-hidden="true"></i> Sign in</a></li>
					<li><a href="#" data-toggle="modal" data-target="#myModal3"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Sign up</a></li>
				</ul>

		</div>
		<div class="clearfix"> </div>
	</div>
<div class="header_mid">
		<div class="w3layouts_header_mid">
			<ul>
				<li>
					<div class="header_contact_details_agile"><i class="fa fa-envelope-o" aria-hidden="true"></i>
						<div class="w3l_header_contact_details_agile">
							 <div class="header-contact-detail-title">Send us a Message</div> 
							<a href="mailto:Admin@example.com">info@example.com</a>
						</div>
				   </div>
			    </li>
				<li>
					<div class="header_contact_details_agile"><i class="fa fa-phone" aria-hidden="true"></i>
						<div class="w3l_header_contact_details_agile">
							 <div class="header-contact-detail-title">Give us a Call</div> 
							<a class="w3l_header_contact_details_agile-info_inner"> 919-993-1000 </a>
						</div>
				   </div>
			    </li>
				<li>
					<div class="header_contact_details_agile"><i class="fa fa-clock-o" aria-hidden="true"></i>
						<div class="w3l_header_contact_details_agile">
							 <div class="header-contact-detail-title">Opening Hours</div> 
							<a class="w3l_header_contact_details_agile-info_inner">Mon - Sat: 7:00 - 18:00</a>
						</div>
				   </div>
			    </li>
				<li>
					<div class="header_contact_details_agile"><i class="fa fa-map-marker" aria-hidden="true"></i>
						<div class="w3l_header_contact_details_agile">
							 <div class="header-contact-detail-title">3007 Sarah Drive</div> 
								<a class="w3l_header_contact_details_agile-info_inner">Chennai, LA 70538 </a>
						</div>
				   </div>
			    </li>
			</ul>
		</div>
	</div>
	<div class="banner">
		<nav class="navbar navbar-default">
			<div class="navbar-header navbar-left">
				<button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1">
					<span class="sr-only">Toggle navigation</span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
					<span class="icon-bar"></span>
				</button>
				<h1><a class="navbar-brand" href="index.html"><span>E</span>Banking</a></h1>
			</div>
			<!-- Collect the nav links, forms, and other content for toggling -->
			<div class="collapse navbar-collapse navbar-right" id="bs-example-navbar-collapse-1">
				<nav class="link-effect-2" id="link-effect-2">
					<ul class="nav navbar-nav">
                                            
                                              <li><a href="Welcomeadmin.jsp" >Home</a>
    <!-- sub menu -->
   
  </li>
  <li><a href="adprofile.jsp" style="color:#FFF">My Profile</a>
    <!-- sub menu -->
   
  </li>
  <!-- end sub menu -->
 
  <li><a href="userlist.jsp">User Details</a>
    <!-- sub menu -->
 
  </li>
   <li><a href="mtransfer.jsp">Money Transfer</a>
    <!-- sub menu -->
 
  </li>
   <li><a href="ldetails.jsp">Loan Details</a>
    <!-- sub menu -->
 
  </li>
   
   <li><a href="Login.jsp">Logout</a>
    <!-- sub menu -->
   </li>
                                            
								</ul>
				</nav>
			
			</div>
			
		</nav>
		</div>

<!-- //banner -->	
    <div class="banner1">
	    <div class="wthree_banner1_info">
				<h3><span>E</span>Bank</h3>
		</div>
    </div>
<div class="team">
		<div class="container">  <% String name = (String) session.getAttribute("logname");
 %>
                    
		<h3 class="w3l_header w3_agileits_header">E-Banking <span>(Loan Request Details)</span></h3>
		           
<%
                    String s = request.getAttribute("msg1") != null ? request.getAttribute("msg1").toString() : "";
                    out.println("<h3>"+s+"</h3>");%>
       <form action="loanreq" method="post">
           <input type="text" name="time" size="25" value="<%Date date=new Date();String s1=date.toString();out.println(s1);%>"/>

           			<div class="w3-row-padding w3-margin-bottom">
   
<div class="w3-col m12">

						<!-- Zero Configuration Table -->
						<div class="panel panel-default">
							<div class="panel-heading">Loan Request</div>
							<div class="panel-body">
							
				
								<table id="zctb" class="display table table-striped table-bordered table-hover" cellspacing="0" width="100%">
						            <thead>
                                                                 <th>RID</th>
                                    <th>Username</th>
                                    <th>Loan Type</th>
                                    <th>Account Number</th>
                                    <th>Loan amount</th>
                                    <th>Security Property</th>
                                    <th>Property Details</th>
                                    <th>Status</th>
                                    <th>Date/Time</th>
                                    <th>Confirmation</th>
                                                                </thead>
                                                                <tbody>
                                    <%
                                    String title=(String) session.getAttribute("logname");
                                

                                        try {
                                          
                                            Class.forName("com.mysql.jdbc.Driver").newInstance();
                                            Connection con = (Connection) DriverManager.getConnection("jdbc:mysql://localhost:3306/ebank", "root", "");
                                          
                                            String sa = "select * from lrequest";
                                            PreparedStatement pr = con.prepareStatement(sa);
                                            ResultSet rs = pr.executeQuery();
                                    %>

                                   
                               
                                                                       

                                    <%
                    while (rs.next()) {%>

                   
 <tr><td><%=rs.getString(1)%><input type="hidden" value="<%=rs.getString(1)%>" name="rid"</td>
 
<td><%=rs.getString(2)%></td><input type="hidden" value="<%=rs.getString(2)%>" name="username"</td>
  <td><%=algorithm.NewClass.decrypt(rs.getString(3))%></td>
 <td><%=algorithm.NewClass.decrypt(rs.getString(4))%></td><input type="hidden" value="<%=algorithm.NewClass.decrypt(rs.getString(4))%>" name="accno"</td>
 <input type="hidden" value="<%=rs.getString(5)%>" name="camount"</td>
<td><%=rs.getString(6)%><input type="hidden" value="<%=rs.getString(6)%>" name="rqamount"</td></td>
  <td><%=algorithm.NewClass.decrypt(rs.getString(7))%></td>
 <td><%=algorithm.NewClass.decrypt(rs.getString(8))%></td>
 
<td><%=(rs.getString(9))%></td>
  <td><%=algorithm.NewClass.decrypt(rs.getString(10))%></td>
  <td><input type="submit" value="Confirm Request" /></td></tr>
                      
                                             
                                  


                                    <%	}
                                            con.close();
                                            pr.close();
                                            rs.close();

                                        } catch (Exception e) {
                                            System.out.println(e);
                                        }




%></tbody>
                                                                </table>
                                                        </div>
                                                </div>
                                                         
</div>
                                </div>
     </form>
  
 
                </div>
</div>
                                                               
<!-- END footer -->
</body>
</html>