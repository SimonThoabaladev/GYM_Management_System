<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String url = "jdbc:mysql://localhost:3306/gymdb";
    String dbUser = "root";
    String dbPass = "123456";

    Connection conn = null;
    PreparedStatement ps = null;
    String msg = "";

    int id = 0;

    try {
        id = Integer.parseInt(request.getParameter("id"));

        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, dbUser, dbPass);

        String deleteSQL = "DELETE FROM payments WHERE id = ?";
        ps = conn.prepareStatement(deleteSQL);
        ps.setInt(1, id);

        int deleted = ps.executeUpdate();

        if (deleted > 0) {
            msg = "Payment deleted successfully.";
        } else {
            msg = "No record found to delete.";
        }

    } catch (Exception e) {
        msg = "Error: " + e.getMessage();
    } finally {
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }

    // Redirect or show message
    response.sendRedirect("listPayments.jsp?msg=" + java.net.URLEncoder.encode(msg, "UTF-8"));
%>
