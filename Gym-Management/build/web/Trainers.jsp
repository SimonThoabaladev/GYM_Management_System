<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Loan Types</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
        }
        .btn-edit {
            background-color: green;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
        }
        .btn-delete {
            background-color: red;
            color: white;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Days</th>
            <th>Duration</th>
            <th>Sets</th>
            <th>Identity Number</th>
            <th>Action</th>
        </tr>

        <%
            String url = "jdbc:mysql://localhost:3306/gymdb";
            String user = "root";
            String password = "123456";

            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                String sql = "SELECT * FROM trainers";
                stmt = conn.createStatement();
                rs = stmt.executeQuery(sql);

                while (rs.next()) {
                    String id = rs.getString("id");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= rs.getString("first_name") %></td>
            <td><%= rs.getString("last_name") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("days") %></td>
            <td><%= rs.getString("duration") %></td>
            <td><%= rs.getString("sets") %></td>
            <td><%= rs.getString("identity_number") %></td>
            <td>
                <form action="EditButton.jsp" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= id %>">
                    <input type="submit" value="Edit" class="btn-edit">
                </form>
                <form action="UpdateButton.jsp" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this trainer?');">
                    <input type="hidden" name="id" value="<%= id %>">
                    <input type="submit" value="Delete" class="btn-delete">
                </form>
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
