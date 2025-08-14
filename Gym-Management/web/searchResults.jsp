<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payment Search</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .search-container {
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f5f5f5;
            border-radius: 5px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: left;
        }
        th {
            background-color: #f2f2f2;
        }
        .no-result {
            padding: 15px;
            background-color: #ffeeee;
            border: 1px solid #ffcccc;
            border-radius: 5px;
            margin-top: 20px;
        }
        .search-btn {
            background-color: #4CAF50;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .search-btn:hover {
            background-color: #45a049;
        }
        .search-input {
            padding: 8px;
            width: 300px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="search-container">
        <form method="get" action="">
            <label for="searchTerm">Search by Name or ID:</label>
            <input type="text" id="searchTerm" name="searchTerm" class="search-input" 
                   value="<%= request.getParameter("searchTerm") != null ? request.getParameter("searchTerm") : "" %>">
            <button type="submit" class="search-btn">Search</button>
            <a href="?" style="margin-left: 10px;">Show All</a>
        </form>
    </div>

    <%
        String url = "jdbc:mysql://localhost:3306/gymdb";
        String user = "root";
        String password = "123456";

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String searchTerm = request.getParameter("searchTerm");
        boolean hasResults = false;
    %>

    <% if (searchTerm != null && !searchTerm.isEmpty()) { %>
        <h3>Search Results for: <%= searchTerm %></h3>
    <% } %>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Gender</th>
            <th>Amount</th>
            <th>Notes</th>
            <th>Payment Date</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                
                String sql;
                if (searchTerm != null && !searchTerm.isEmpty()) {
                    sql = "SELECT * FROM payments WHERE name LIKE ? OR id = ?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, "%" + searchTerm + "%");
                    // Try to parse as ID if search term is numeric
                    try {
                        int id = Integer.parseInt(searchTerm);
                        pstmt.setInt(2, id);
                    } catch (NumberFormatException e) {
                        pstmt.setString(2, searchTerm);
                    }
                } else {
                    sql = "SELECT * FROM payments";
                    pstmt = conn.prepareStatement(sql);
                }
                
                rs = pstmt.executeQuery();

                while (rs.next()) {
                    hasResults = true;
                    String id = rs.getString("id");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("gender") %></td>
            <td><%= rs.getString("amount") %></td>
            <td><%= rs.getString("notes") %></td>
            <td><%= rs.getString("payment_date") %></td>
        </tr>
        <%
                }
            } catch (SQLException | ClassNotFoundException e) {
                e.printStackTrace();
                out.println("<div class='no-result'>Error: " + e.getMessage() + "</div>");
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (pstmt != null) pstmt.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
    </table>

    <% if (searchTerm != null && !searchTerm.isEmpty() && !hasResults) { %>
        <div class="no-result">No user found matching '<%= searchTerm %>'</div>
    <% } %>
</body>
</html>