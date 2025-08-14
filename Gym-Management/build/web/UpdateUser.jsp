<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String url = "jdbc:mysql://localhost:3306/gymdb";
    String dbUser = "root";
    String dbPass = "123456";

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String msg = "";
    int id = 0;
    String name = "", gender = "", notes = "", paymentType = "";
    double amount = 0;
    String paymentDate = "", nextDueDate = "";

    // Check if this is a form submission
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            id = Integer.parseInt(request.getParameter("id"));
            name = request.getParameter("name");
            gender = request.getParameter("gender");
            amount = Double.parseDouble(request.getParameter("amount"));
            notes = request.getParameter("notes");
            paymentDate = request.getParameter("payment_date");
            paymentType = request.getParameter("payment_type");
            nextDueDate = request.getParameter("next_due_date");

            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(url, dbUser, dbPass);

            String updateSQL = "UPDATE payments SET name=?, gender=?, amount=?, notes=?, payment_date=?, payment_type=?, next_due_date=? WHERE id=?";
            ps = conn.prepareStatement(updateSQL);
            ps.setString(1, name);
            ps.setString(2, gender);
            ps.setDouble(3, amount);
            ps.setString(4, notes);
            ps.setString(5, paymentDate);
            ps.setString(6, paymentType);
            ps.setString(7, nextDueDate);
            ps.setInt(8, id);

            int updated = ps.executeUpdate();
            msg = updated > 0 ? "Payment updated successfully!" : "Update failed.";

        } catch (Exception e) {
            msg = "Error: " + e.getMessage();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    } else {
        // Initial page load for editing
        try {
            id = Integer.parseInt(request.getParameter("id"));
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(url, dbUser, dbPass);
            String selectSQL = "SELECT * FROM payments WHERE id=?";
            ps = conn.prepareStatement(selectSQL);
            ps.setInt(1, id);
            rs = ps.executeQuery();

            if (rs.next()) {
                name = rs.getString("name");
                gender = rs.getString("gender");
                amount = rs.getDouble("amount");
                notes = rs.getString("notes");
                paymentDate = rs.getString("payment_date");
                paymentType = rs.getString("payment_type");
                nextDueDate = rs.getString("next_due_date");
            } else {
                msg = "Payment not found.";
            }
        } catch (Exception e) {
            msg = "Error: " + e.getMessage();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Payment</title>
    <style>
        form {
            width: 400px;
            margin: auto;
        }
        label {
            display: block;
            margin-top: 10px;
        }
        input, textarea {
            width: 100%;
            padding: 6px;
            margin-top: 4px;
        }
        .btn-submit {
            margin-top: 15px;
            background-color: green;
            color: white;
            padding: 8px 12px;
            border: none;
            cursor: pointer;
        }
        .message {
            text-align: center;
            color: blue;
            font-weight: bold;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <h2 style="text-align:center;">Edit Payment Record</h2>

    <div class="message"><%= msg %></div>

    <form method="post">
        <input type="hidden" name="id" value="<%= id %>" />

        <label>Name:</label>
        <input type="text" name="name" value="<%= name %>" required />

        <label>Gender:</label>
        <input type="text" name="gender" value="<%= gender %>" required />

        <label>Amount:</label>
        <input type="number" name="amount" value="<%= amount %>" required />

        <label>Notes:</label>
        <textarea name="notes"><%= notes %></textarea>

        <label>Payment Date:</label>
        <input type="date" name="payment_date" value="<%= paymentDate %>" required />

        <label>Payment Type:</label>
        <input type="text" name="payment_type" value="<%= paymentType %>" required />

        <label>Next Due Date:</label>
        <input type="date" name="next_due_date" value="<%= nextDueDate %>" required />

        <button type="submit" class="btn-submit">Update</button>
    </form>
</body>
</html>
