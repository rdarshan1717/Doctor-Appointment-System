<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>CheckUp</title>
    <link rel="icon" type="image/x-icon" href="icon.png">
    <link rel="stylesheet" href="style_admin.css">
</head>
<body>
   
    <nav>
        <a href="logout.jsp">Logout</a>  
        <a href="dashboard.jsp">Pending List</a>
        <h1>Apollo Hospital</h1>
    </nav><center class="container">
    <h1>Check Up List</h1></center>
    <%
            Connection connection = null;
            try {
                Class.forName("com.mysql.jdbc.Driver");
                connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/dr_appoint", "root", "");
                Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery("SELECT * FROM patient WHERE status = 1");
                while (resultSet.next()) {
                %>
                  <div class="container">
                    Name : <%= resultSet.getString("firstName") %>         
                    <%= resultSet.getString("lastName") %>  <br>
                    Number : <%= resultSet.getString("mobileNumber") %>  <br>
                    Disease : <%= resultSet.getString("disease") %><br>
                     Status : <%
                        int s1 = resultSet.getInt("checkup_status");
                        
                        if(s1 == 2){
                            out.println("Pending");
                        }if(s1 == 1){
                            out.println("CheckUp Completed");
                        }
                    %>
                    <form action="checkup_status.jsp" method="POST">
                        <input type="hidden" name="mobileNumber" value="<%= resultSet.getString("mobileNumber") %>">
                        <input type="submit" class="approve" name="action" value="Completed">
                    </form>

                  </div>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            } finally {
                if (connection != null) {
                    connection.close();
                }
            }
        %> 
</body>
</html>
