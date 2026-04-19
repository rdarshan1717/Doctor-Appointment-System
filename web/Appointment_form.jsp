<%@page import="java.sql.*"%>
<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Appointement Form</title>
    <link rel="icon" type="image/x-icon" href="icon.png">
    <link rel="stylesheet" href="style1.css">
</head>
<body>
       <%! 
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            Date currentDate = new Date();
            Date nextDate = new Date(currentDate.getTime() + 86400000);
            String formattedNextDate = dateFormat.format(nextDate);
        %>
     <nav>
        <a href="/Home">&laquo; Back</a>
        <h1>Apollo Hospital</h1>
    </nav>
    <div class="container">
        <h1>Appointment <p>Date : <%= formattedNextDate%>, Time : 11 to 12 </p></h1>      
        <form action="Appointment_form.jsp" method="post">
            <input type="text" name="firstName" placeholder="First Name "required>
            <input type="text" name="lastName" placeholder="Last Name" required>
            <input type="text" name="mobileNumber" placeholder="Mobile Number" required>
            <input type="text" name="disease" placeholder="Disease" required>
            <button type="submit" id="app">Add Appointment</button>
        </form>
        <div class="signup-link">
            <p>If the Appointment is added? <a href="status.jsp">Check Status</a></p>
            <br>
    <%
        if (request.getMethod().equals("POST")) {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String mobileNumber = request.getParameter("mobileNumber");
            String  disease= request.getParameter("disease");

            try {
               Class.forName("com.mysql.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost/dr_appoint", "root", "");
                Statement stmt = conn.createStatement();
                String query = "INSERT INTO patient VALUES ('" + firstName + "', '" + lastName + "','" + mobileNumber + "', '" + disease + "', 2,2)";
                int rows = stmt.executeUpdate(query) - 1;
                
                if (rows == 0) {
                    out.println("Appointment Ragister Successful");
                } else {
                    out.println("Appointment Registration failed. Please try again.");
                }
                stmt.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    %>
    </div>
</div>
</body>
</html>


