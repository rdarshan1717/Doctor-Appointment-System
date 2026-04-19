<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="icon" type="image/x-icon" href="icon.png">
    <link rel="stylesheet" href="style1.css">
</head>
<body>
     <nav>
        <a href="/Home">&laquo; Back</a>
        <h1>Apollo Hospital</h1>
    </nav>
    <div class="container">
        <h1>Login</h1>      
        <form action="login.jsp" method="post">
            <input type="text" name="username" placeholder="Username" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Login</button>
        </form>
        <div class="signup-link">
            <p>Don't have an account? <a href="signup.jsp">Sign up</a></p>
            <br>
    
    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        if (username != null && password != null) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost/dr_appoint", "root", "");
                Statement stmt = conn.createStatement();
                String query = "SELECT * FROM users WHERE username='" + username + "' AND password='" + password + "'";
                ResultSet rs = stmt.executeQuery(query);
                
                if (rs.next()) {
                    session.setAttribute("username", username);
                    response.sendRedirect("dashboard.jsp");
                } else {
                    out.println("Invalid username or password.");
                }

                rs.close();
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
