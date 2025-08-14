<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Users</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body class="p-4">
    <div class="container">
        <h2 class="mb-4">Users</h2>
        <table class="table table-bordered">
            <thead class="table-dark">
                <tr><th>Name</th><th>Payment</th><th>Status</th><th>Actions</th></tr>
            </thead>
            <tbody>
<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/gym_db", "root", "password");
    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM user");

    while (rs.next()) {
        int id = rs.getInt("id");
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("payment") %></td>
    <td><%= rs.getString("status") %></td>
    <td>
        <!-- Edit Button triggers modal -->
        <button class="btn btn-sm btn-primary" data-bs-toggle="modal" data-bs-target="#editModal<%=id%>">Edit</button>

        <!-- Delete Form -->
        <form action="UserActionsServlet" method="post" class="d-inline">
            <input type="hidden" name="id" value="<%=id%>">
            <input type="hidden" name="action" value="delete">
            <button class="btn btn-sm btn-danger" type="submit">Delete</button>
        </form>
    </td>
</tr>

<!-- Modal for Editing -->
<div class="modal fade" id="editModal<%=id%>" tabindex="-1">
  <div class="modal-dialog">
    <form class="modal-content" method="post" action="UserActionsServlet">
      <div class="modal-header">
        <h5 class="modal-title">Edit User</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%=id%>">
        <input class="form-control mb-2" name="name" value="<%=rs.getString("name")%>" placeholder="Name" required>
        <input class="form-control mb-2" name="payment" value="<%=rs.getString("payment")%>" placeholder="Payment" required>
        <input class="form-control mb-2" name="arrias" value="<%=rs.getString("arrias")%>" placeholder="Arrias">
        <input class="form-control mb-2" name="month_paid" value="<%=rs.getString("month_paid")%>" placeholder="Month Paid">
        <input class="form-control mb-2" name="identity_number" value="<%=rs.getString("identity_number")%>" placeholder="Identity Number" required>
        <select class="form-control" name="status" required>
            <option value="Active" <%= rs.getString("status").equals("Active") ? "selected" : "" %>>Active</option>
            <option value="Inactive" <%= rs.getString("status").equals("Inactive") ? "selected" : "" %>>Inactive</option>
        </select>
      </div>
      <div class="modal-footer">
        <button type="submit" class="btn btn-success">Save</button>
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
      </div>
    </form>
  </div>
</div>
<%
    }
    rs.close(); stmt.close(); conn.close();
%>
            </tbody>
        </table>
    </div>
</body>
</html>
