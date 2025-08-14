<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shift Insert Action</title>
</head>
<body>
<%
    String shifttitle = request.getParameter("shifttitle");
    String shiftfromtime = request.getParameter("shiftfromtime");
    String shifttotime = request.getParameter("shifttotime");

    // Get username from session or fallback
    String createdby = (String) session.getAttribute("username");
    if (createdby == null) {
        createdby = "system";
    }

    String url = "jdbc:mysql://localhost:3306/gymdb";
    String user = "root";
    String password = "123456";

    Connection conn = null;
    PreparedStatement stmt = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);

        String sql = "INSERT INTO shifts (shifttitle, shiftfromtime, shifttotime, createdby) VALUES (?, ?, ?, ?)";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, shifttitle);
        stmt.setString(2, shiftfromtime);
        stmt.setString(3, shifttotime);
        stmt.setString(4, createdby);

        int rows = stmt.executeUpdate();

        if (rows > 0) {
%>
            <h2 style="color: green;">✅ Shift saved successfully!</h2>
            <p><strong>Shift Title:</strong> <%= shifttitle %></p>
            <p><strong>From Time:</strong> <%= shiftfromtime %></p>
            <p><strong>To Time:</strong> <%= shifttotime %></p>
            <p><strong>Created By:</strong> <%= createdby %></p>
<%
        } else {
%>
            <h2 style="color: red;">❌ Failed to save shift.</h2>
<%
        }


    } catch (Exception e) {
        e.printStackTrace();
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    } finally {
        try {
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>
</body>
</html>
