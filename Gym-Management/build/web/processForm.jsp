<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    // Initialize variables
    String errorMessage = null;
    
    // Get form parameters with null checks
    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String email = request.getParameter("email");
    String mobile = request.getParameter("mobile");
    String gender = request.getParameter("gender");
    String subscription = request.getParameter("subscription");
    
    // Validate required fields
    if (firstName == null || firstName.trim().isEmpty() ||
        lastName == null || lastName.trim().isEmpty() ||
        email == null || email.trim().isEmpty()) {
        errorMessage = "First name, last name, and email are required fields";
    }

    // Get creator from session or default to "system"
    String createdBy = (String) session.getAttribute("username");
    if (createdBy == null) {
        createdBy = "system";
    }

    // Only proceed if no validation errors
    if (errorMessage == null) {
        // Database connection details
        String url = "jdbc:mysql://localhost:3306/gymdb";
        String user = "root";
        String password = "123456";

        Connection conn = null;
        PreparedStatement pstmt = null;
        
        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Create connection
            conn = DriverManager.getConnection(url, user, password);
            
            // Prepare SQL statement for users table
            String sql = "INSERT INTO users (first_name, last_name, email, mobile, gender, subscription_type, created_by) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?)";
            
            pstmt = conn.prepareStatement(sql);
            
            // Set parameters
            pstmt.setString(1, firstName.trim());
            pstmt.setString(2, lastName.trim());
            pstmt.setString(3, email.trim());
            pstmt.setString(4, mobile != null ? mobile.trim() : null);
            pstmt.setString(5, gender);
            pstmt.setString(6, subscription);
            pstmt.setString(7, createdBy);
            
            // Execute query
            int rowsAffected = pstmt.executeUpdate();
            
            if(rowsAffected > 0) {
                // Success - redirect to success page
                response.sendRedirect("registrationSuccess.jsp");
                return;
            } else {
                errorMessage = "Failed to insert record into database";
            }
            
        } catch(SQLException e) {
            errorMessage = "Database error: " + e.getMessage();
            if (e.getMessage().contains("Duplicate entry") && e.getMessage().contains("email")) {
                errorMessage = "This email address is already registered";
            }
        } catch(ClassNotFoundException e) {
            errorMessage = "JDBC driver not found: " + e.getMessage();
        } finally {
            // Close resources
            if(pstmt != null) try { pstmt.close(); } catch(SQLException e) {}
            if(conn != null) try { conn.close(); } catch(SQLException e) {}
        }
    }

    // If we got here, there was an error - store in session and redirect
    session.setAttribute("errorMessage", errorMessage);
    session.setAttribute("formData", request.getParameterMap());
    response.sendRedirect("registrationError.jsp");
%>