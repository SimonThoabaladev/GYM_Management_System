<%@ page import="java.sql.*" %>
<%
    // Get all parameters from the form
    String id = request.getParameter("id");
    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String email = request.getParameter("email");
    String days = request.getParameter("days");
    String duration = request.getParameter("duration");
    String sets = request.getParameter("sets");
    String identityNumber = request.getParameter("identityNumber");
    String paymentDate = request.getParameter("paymentDate");
    
    // Database connection details
    String url = "jdbc:mysql://localhost:3306/gymdb";
    String user = "root";
    String password = "123456";
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    
    try {
        // Load JDBC driver and establish connection
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, password);
        
        // Prepare SQL update statement
        String sql = "UPDATE trainers SET " +
                     "first_name = ?, " +
                     "last_name = ?, " +
                     "email = ?, " +
                     "days = ?, " +
                     "duration = ?, " +
                     "sets = ?, " +
                     "identity_number = ?, " +
                     "payment_date = ? " +
                     "WHERE id = ?";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, firstName);
        pstmt.setString(2, lastName);
        pstmt.setString(3, email);
        pstmt.setString(4, days);
        pstmt.setString(5, duration);
        pstmt.setString(6, sets);
        pstmt.setString(7, identityNumber);
        pstmt.setString(8, paymentDate);
        pstmt.setString(9, id);
        
        // Execute the update
        int rowsAffected = pstmt.executeUpdate();
        
        if (rowsAffected > 0) {
            // Redirect to edit form with success message
            response.sendRedirect("EditTrainer.jsp?id=" + id + "&success=Trainer updated successfully");
        } else {
            // Redirect back to edit form with error message
            response.sendRedirect("EditTrainer.jsp?id=" + id + "&error=No changes made or trainer not found");
        }
    } catch (SQLException | ClassNotFoundException e) {
        e.printStackTrace();
        // Redirect back to edit form with error message
        response.sendRedirect("EditTrainer.jsp?id=" + id + "&error=Error updating trainer: " + e.getMessage());
    } finally {
        // Clean up resources
        try {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>