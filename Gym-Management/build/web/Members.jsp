<%-- 
    Document   : LoanMaster
    Created on : Mar 11, 2025, 10:43:50?AM
    Author     : HP
--%>

<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Loan Types</title>
       

    <table border="1">
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Subscription Type</th>
            <th>Mobile</th>
            <th>Gender</th>
            
        </tr>
     

        <%
            // JDBC Connection Details
            String url = "jdbc:mysql://localhost:3306/gymdb";  // Your database name
            String user = "root";  // Database username
            String password = "123456";  // Database password

            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                // Load MySQL JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Establish connection
                conn = DriverManager.getConnection(url, user, password);

                // SQL Query to Retrieve Loan Types
                String sql = "SELECT * FROM users";  // Your table name
                stmt = conn.createStatement();
                rs = stmt.executeQuery(sql);

                // Loop through the result set and display data
                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getString("id") %></td>   <!-- Display loan name -->
                        <td><%= rs.getString("first_name") %></td>   <!-- Display fixed rate -->
                        <td><%= rs.getString("last_name") %></td>   <!-- Display description -->
                        <td><%= rs.getString("email") %></td> 
                        <td><%= rs.getString("subscription_type") %></td> 
                        <td><%= rs.getString("mobile") %></td> 
                        <td><%= rs.getString("gender") %></td> 
                        <td>
                            
                        </td>
                    </tr>
                    
                    
        <%
                }
            } catch (SQLException | ClassNotFoundException e) {
                e.printStackTrace();
                out.println("<h3>Error: " + e.getMessage() + "</h3>");
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
    </table>
</body>
</html>


