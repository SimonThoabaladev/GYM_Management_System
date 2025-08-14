<%-- 
    Document   : Payment
    Created on : May 3, 2025, 11:38:58 AM
    Author     : HP
--%>
<%@ page import="java.io.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f8f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .form-container {
            background: #fff;
            padding: 30px 40px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 8px;
            width: 350px;
        }
        .form-container h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        select, input[type="text"], textarea {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #999;
            border-radius: 4px;
            font-size: 14px;
        }
        textarea {
            height: 100px;
        }
        button {
            display: block;
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            background-color: transparent;
            border: 1px solid #999;
            color: #000;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background-color: #eee;
        }
    </style>
</head>
<body>

<%
    String name = request.getParameter("name");
    String gender = request.getParameter("gender");
    String date = request.getParameter("paymentDate");
    String amount = request.getParameter("paymentAmount");
    String notes = request.getParameter("notes");

    if (name != null && gender != null && date != null && amount != null) {
%>
    <script>alert("Payment saved for <%= name %>!");</script>
<%
        // Here you could add code to store the data in a database
    }
%>

<div class="form-container">
    <h2>Payment</h2>
    <form method="post" action="ProcessPaymentServlet">
       <%@ page import="java.sql.*" %>
<select name="name" required>
    <option selected disabled>-----Select Name-----</option>
    <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // Load MySQL JDBC driver
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/gymdb", "root", "123456");
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT first_name FROM users");

            while (rs.next()) {
                String first_name = rs.getString("first_name");
    %>
                <option value="<%= first_name %>"><%= first_name %></option>
    <%
            }
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
</select>

        <select name="gender" required>
            <option selected disabled>-----Select Gender -----</option>
            <option>Male</option>
            <option>Female</option>
        </select>
        
        <input type="text" name="paymentAmount" placeholder="Payment Amount" required>
        <textarea name="notes" placeholder=""></textarea>
        <button type="submit">SAVE</button>
    </form>
</div>

</body>
</html>
