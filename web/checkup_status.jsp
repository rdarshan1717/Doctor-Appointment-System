<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Status</title>
</head>
<body>
<%
    String mobileNumber = request.getParameter("mobileNumber");

    String url = "jdbc:mysql://localhost:3306/dr_appoint";
    String user = "root";
    String password = "";
    Connection conn = null;
    PreparedStatement pstmt = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        String updateQuery = "UPDATE patient SET checkup_status = 1 WHERE mobileNumber = ?";
        pstmt = conn.prepareStatement(updateQuery);
        pstmt.setString(1, mobileNumber);
        pstmt.executeUpdate();

        response.sendRedirect("Checkup_patient.jsp");

    } catch (Exception e) {
        e.printStackTrace();
        out.println("Error updating status.");
    } finally {
        if (pstmt != null) {
            pstmt.close();
        }
        if (conn != null) {
            conn.close();
        }
    }
%>
</body>
</html>
