<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Member Report</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
            margin: auto;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        h2 {
            text-align: center;
        }
    </style>
</head>
<body>
<%
    String url = "jdbc:mysql://localhost:3306/gymdb";
    String user = "root";
    String pass = "123456";

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();

        String query = "SELECT * FROM users";
        rs = stmt.executeQuery(query);
%>

<h2>Users</h2>
<table>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Subscription</th>
        <th>Mobile</th>
        <th>Gender</th>
    </tr>

<%
    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("first_name") %></td>
        <td><%= rs.getString("last_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("subscription_type") %></td>
        <td><%= rs.getString("mobile") %></td>
        <td><%= rs.getString("gender") %></td>
    </tr>
<%
    }
%>
</table>

<%
    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>



<%

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();

        String query = "SELECT * FROM trainers";
        rs = stmt.executeQuery(query);
%>

<h2>Trainers</h2>
<table>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Days</th>
        <th>Duration</th>
        <th>Sets</th>
        <th>Identity Number</th>
    </tr>

<%
    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("first_name") %></td>
        <td><%= rs.getString("last_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("days") %></td>
        <td><%= rs.getString("duration") %></td>
        <td><%= rs.getString("sets") %></td>
        <td><%= rs.getString("identity_number") %></td>
    </tr>
<%
    }
%>
</table>

<%
    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>


<%

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();

        String query = "SELECT * FROM shifts";
        rs = stmt.executeQuery(query);
%>




<h2>Shifts</h2>
<table>
    <tr>
        <th>ID</th>
        <th>shifttitle</th>
        <th>shiftfromtime</th>
        <th>shifttotime</th>
        <th>createdby</th>
        <th>datecreated</th>
        
    </tr>

<%
    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("shifttitle") %></td>
        <td><%= rs.getString("shiftfromtime") %></td>
        <td><%= rs.getString("shifttotime") %></td>
        <td><%= rs.getString("createdby") %></td>
        <td><%= rs.getString("datecreated") %></td>
       
    </tr>
<%
    }
%>
</table>

<%
    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>





<%

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();

        String query = "SELECT * FROM packages";
        rs = stmt.executeQuery(query);
%>




<h2>Packages</h2>
<table>
    <tr>
        <th>ID</th>
        <th>packagetitle</th>
        <th>packagefee</th>
        <th>packagedeciptions</th>
        <th>createdby</th>
        <th>datecreated</th>
        
    </tr>

<%
    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("packagetitle") %></td>
        <td><%= rs.getString("packagefee") %></td>
        <td><%= rs.getString("packagedescription") %></td>
        <td><%= rs.getString("createdby") %></td>
        <td><%= rs.getString("datecreated") %></td>
       
    </tr>
<%
    }
%>
</table>

<%
    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>



<%

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();

        String query = "SELECT * FROM contacts";
        rs = stmt.executeQuery(query);
%>




<h2>contacts</h2>
<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Subject</th>
        <th>Message</th>
        <th>Submitted At</th>
        
    </tr>

<%
    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("subject") %></td>
        <td><%= rs.getString("message") %></td>
        <td><%= rs.getString("submitted_at") %></td>
       
    </tr>
<%
    }
%>
</table>

<%
    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>



<%

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();

        String query = "SELECT * FROM client";
        rs = stmt.executeQuery(query);
%>




<h2>Clients</h2>
<table>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Username</th>
        <th>Password</th>
        <th>Created</th>
        
        
    </tr>

<%
    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("first_name") %></td>
        <td><%= rs.getString("last_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("username") %></td>
        <td><%= rs.getString("password") %></td>
        <td><%= rs.getString("created_at") %></td>
       
    </tr>
<%
    }
%>
</table>

<%
    } catch (Exception e) {
        out.println("<p>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>





</body>
</html>


<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Report Dashboard</title>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/jquery.dataTables.min.css">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-top: 50px;
        }

        .section {
            background-color: #ffffff;
            border-radius: 10px;
            margin: 30px auto;
            padding: 20px;
            width: 95%;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th {
            background-color: #007BFF;
            color: #fff;
            padding: 12px;
        }

        td {
            padding: 10px;
            border: 1px solid #ddd;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #eaf1fb;
        }

        canvas {
            margin: 20px auto;
            display: block;
        }
    </style>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.js"></script>
    <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
</head>
<body>

<!-- USERS SECTION -->
<%
    int maleCount = 0, femaleCount = 0;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(url, user, pass);
        stmt = conn.createStatement();
        rs = stmt.executeQuery("SELECT * FROM users");
%>
    <div class="section">
        <h2>Users</h2>
        <canvas id="genderChart"></canvas>
        <table id="usersTable">
            <thead><tr><th>ID</th><th>First Name</th><th>Last Name</th><th>Email</th><th>Subscription</th><th>Mobile</th><th>Gender</th></tr></thead>
            <tbody>
<%
        while (rs.next()) {
            String gender = rs.getString("gender");
            if ("male".equalsIgnoreCase(gender)) maleCount++;
            if ("female".equalsIgnoreCase(gender)) femaleCount++;
%>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("first_name") %></td>
                    <td><%= rs.getString("last_name") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("subscription_type") %></td>
                    <td><%= rs.getString("mobile") %></td>
                    <td><%= rs.getString("gender") %></td>
                </tr>
<% } %>
            </tbody>
        </table>
    </div>
    <script>
        $(document).ready(() => $('#usersTable').DataTable());
        new Chart(document.getElementById('genderChart').getContext('2d'), {
            type: 'doughnut',
            data: {
                labels: ['Male', 'Female'],
                datasets: [{
                    data: [<%= maleCount %>, <%= femaleCount %>],
                    backgroundColor: ['#3498db', '#e74c3c']
                }]
            }
        });
    </script>
<% } finally { if (rs != null) rs.close(); if (stmt != null) stmt.close(); if (conn != null) conn.close(); } %>

<!-- REPEAT FOR OTHER TABLES: trainers, shifts, packages, contacts, client -->
<!-- Copy and modify the above block with respective SQL queries and chart logic if needed -->

</body>
</html>
