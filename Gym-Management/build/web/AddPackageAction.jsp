<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Package</title>
</head>
<body>
<%
    String packagetitle = request.getParameter("packagetitle");
    double packagefee = Double.parseDouble(request.getParameter("packagefee"));
    String packagedescription = request.getParameter("packagedescription");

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

        String sql = "INSERT INTO packages (packagetitle, packagefee, packagedescription, createdby) VALUES (?, ?, ?, ?)";

        stmt = conn.prepareStatement(sql);
        stmt.setString(1, packagetitle);
        stmt.setDouble(2, packagefee);
        stmt.setString(3, packagedescription);
        stmt.setString(4, createdby);

        int rowsAffected = stmt.executeUpdate();

        if (rowsAffected > 0) {
%>
            <h2 style="color: green;">✅ Package saved successfully!</h2>
            <p><strong>Title:</strong> <%= packagetitle %></p>
            <p><strong>Fee:</strong> <%= packagefee %></p>
            <p><strong>Description:</strong> <%= packagedescription %></p>
            <p><strong>Created By:</strong> <%= createdby %></p>
<%
        } else {
%>
            <h2 style="color: red;">❌ Failed to save package.</h2>
<%
        }
    } catch (SQLException | ClassNotFoundException e) {
        e.printStackTrace();
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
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
