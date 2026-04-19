<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Status</title>
    <link rel="icon" type="image/x-icon" href="icon.png">
    <link rel="stylesheet" href="style1.css">
</head>
<body>
     <nav>
        <a href="Appointment_form.jsp">&laquo; Back</a>
        <h1>Apollo Hospital</h1>
    </nav>
    <div class="container">
        <h1>Search </h1>      
        <form action="patient.jsp" method="post">
            <input type="text" name="firstName" placeholder="First Name " required>
            <input type="text" name="mobileNumber" placeholder="Mobile Number" required>
            <button type="submit" id="app">Search</button>
        </form>
        <div class="signup-link">
            <p>Don't have Registration? <a href="Appointment_form.jsp">Appointment</a></p>
            <br>
    
    <%
        if (request.getMethod().equals("POST")) {
        String firstName = request.getParameter("firstName");
        String mobileNumber = request.getParameter("mobileNumber");
        if (firstName != null && mobileNumber != null) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost/dr_appoint", "root", "");
                Statement stmt = conn.createStatement();
                String query = "SELECT * FROM patient WHERE firstName='" + firstName + "' AND mobileNumber='" + mobileNumber + "'";
                ResultSet rs = stmt.executeQuery(query);
                
                if (rs.next()) {
                } else {
                    out.println("Invalid Name or Mobile Number.");
                }
                
                rs.close();
                stmt.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
    %>
    </div>
</div>
</body>
</html>
