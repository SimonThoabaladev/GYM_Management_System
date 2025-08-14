<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payments</title>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 8px;
            border: 1px solid #ccc;
            text-align: center;
        }
        .btn-edit {
            background-color: green;
            color: white;
            border: none;
            padding: 5px 12px;
            cursor: pointer;
        }
        .btn-delete {
            background-color: red;
            color: white;
            border: none;
            padding: 5px 12px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <h2>Payment Records</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Gender</th>
            <th>Amount</th>
            <th>Notes</th>
            <th>Payment Date</th>
            <th>Payment Type</th>
            <th>Next Due Date</th>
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
                String sql = "SELECT * FROM payments";
                stmt = conn.createStatement();
                rs = stmt.executeQuery(sql);

                while (rs.next()) {
                    int id = rs.getInt("id");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("gender") %></td>
            <td><%= rs.getDouble("amount") %></td>
            <td><%= rs.getString("notes") %></td>
            <td><%= rs.getDate("payment_date") %></td>
            <td><%= rs.getString("payment_type") %></td>
            <td><%= rs.getDate("next_due_date") %></td>
            <td>
                <button class="btn-edit" onclick="location.href='UpdateUser.jsp?id=<%= id %>'">Edit</button>
                <button class="btn-delete" onclick="location.href='DeleteUser.jsp?id=<%= id %>'">Delete</button>
            </td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                try { if (rs != null) rs.close(); } catch (Exception e) {}
                try { if (stmt != null) stmt.close(); } catch (Exception e) {}
                try { if (conn != null) conn.close(); } catch (Exception e) {}
            }
        %>
    </table>
</body>
</html>
