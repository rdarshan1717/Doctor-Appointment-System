<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign up</title>
    <link rel="icon" type="image/x-icon" href="icon.png">
    <link rel="stylesheet" href="style1.css">
</head>
<body>
    <nav>
        <a href="login.jsp">&laquo; Back</a>
        <h1>Apollo Hospital</h1>
    </nav>
    <div class="container">
        <h1>Sign up</h1>     
        <form action="signup.jsp" method="post">
            <input type="text" name="username" placeholder="Username" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Sign up</button>
        </form>
        <div class="login-link">
            <p>Already have an account?  <a href="login.jsp">Login</a></p>
            <br>
    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        if (username != null && password != null) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost/dr_appoint", "root", "");
                Statement stmt = conn.createStatement();
                String query = "INSERT INTO users (username, password) VALUES ('" + username + "', '" + password + "')";
                int rows = stmt.executeUpdate(query);
                
                if (rows > 0) {
                    out.println("Registration successful. You can now log in.");
                } else {
                    out.println("Registration failed. Please try again.");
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
