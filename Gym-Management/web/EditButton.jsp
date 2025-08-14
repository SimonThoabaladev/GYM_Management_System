<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Trainer</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .form-container {
            max-width: 500px;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 5px;
            background-color: #f9f9f9;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"],
        input[type="email"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .btn-submit {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .btn-submit:hover {
            background-color: #45a049;
        }
        .btn-cancel {
            background-color: #f44336;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin-left: 10px;
        }
        .btn-cancel:hover {
            background-color: #d32f2f;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Edit Trainer</h2>
        
        <%
            String id = request.getParameter("id");
            String url = "jdbc:mysql://localhost:3306/gymdb";
            String user = "root";
            String password = "123456";
            
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            
            String firstName = "";
            String lastName = "";
            String email = "";
            String days = "";
            String duration = "";
            String sets = "";
            String identityNumber = "";
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, user, password);
                String sql = "SELECT * FROM trainers WHERE id = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, id);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    firstName = rs.getString("first_name");
                    lastName = rs.getString("last_name");
                    email = rs.getString("email");
                    days = rs.getString("days");
                    duration = rs.getString("duration");
                    sets = rs.getString("sets");
                    identityNumber = rs.getString("identity_number");
                }
            } catch (SQLException | ClassNotFoundException e) {
                e.printStackTrace();
                out.println("<h3>Error: " + e.getMessage() + "</h3>");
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
        
        <form action="Trainers.jsp" method="post">
            <input type="hidden" name="id" value="<%= id %>">
            
            <div class="form-group">
                <label for="firstName">First Name:</label>
                <input type="text" id="firstName" name="firstName" value="<%= firstName %>" required>
            </div>
            
            <div class="form-group">
                <label for="lastName">Last Name:</label>
                <input type="text" id="lastName" name="lastName" value="<%= lastName %>" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<%= email %>" required>
            </div>
            
            <div class="form-group">
                <label for="days">Days:</label>
                <input type="text" id="days" name="days" value="<%= days %>" required>
            </div>
            
            <div class="form-group">
                <label for="duration">Duration:</label>
                <input type="text" id="duration" name="duration" value="<%= duration %>" required>
            </div>
            
            <div class="form-group">
                <label for="sets">Sets:</label>
                <input type="text" id="sets" name="sets" value="<%= sets %>" required>
            </div>
            
            <div class="form-group">
                <label for="identityNumber">Identity Number:</label>
                <input type="text" id="identityNumber" name="identityNumber" value="<%= identityNumber %>" required>
            </div>
            
            <div class="form-group">
                <button type="submit" class="btn-submit">Update Trainer</button>
                <a href="Trainers.jsp" class="btn-cancel">Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>