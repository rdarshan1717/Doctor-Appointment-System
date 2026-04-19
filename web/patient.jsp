<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Patient Status</title>
    <link rel="icon" type="image/x-icon" href="icon.png">
    <link rel="stylesheet" href="style_patient.css">
</head>
<body>
   
    <nav>
        <a href="/Home">&laquo; Back</a>
        <h1>Apollo Hospital</h1>
    </nav>
    <%
            Connection connection = null;
            try{
                String mobileNumber = request.getParameter("mobileNumber");
                String name = request.getParameter("firstName");
               
                Class.forName("com.mysql.jdbc.Driver");
                connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/dr_appoint", "root", "");
                Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery("SELECT * FROM patient WHERE mobileNumber = '"+mobileNumber+"'  AND firstName = '"+name+"'");
                
                if (resultSet.next()) {%>
                     <div class="container">
                    Name : <%= resultSet.getString("firstName") %>         
                    <%= resultSet.getString("lastName") %>  <br>
                    Number : <%= resultSet.getString("mobileNumber") %>  <br>
                    Disease : <%= resultSet.getString("disease") %><br>
                     <div class="aa">Status : <%
                        int s1 = resultSet.getInt("status");
                        
                        if(s1 == 0){
                            out.println("Decline");
                        }if(s1 == 1){
                            out.println("Approved");
                        }
                        if(s1 == 2){
                            out.println("Pending");
                        }%><br>
                        
                         <%
                        int s2 = resultSet.getInt("checkup_status");
                        
                        if(s2 == 2){
                            out.println("Check Up : Pending");
                        }if(s2 == 1){
                            out.println("Check Up : Completed");
                        }
                    %>   
                    </div>
                   <form action="delete_patient.jsp" method="POST">
                        <input type="hidden" name="mobileNumber" value="<%= resultSet.getString("mobileNumber") %>">
                        <input type="submit" class="right" name="action" value="&#10005;">
                    </form>
                  </div>
                      <%
                } else {
                     response.sendRedirect("status.jsp");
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
