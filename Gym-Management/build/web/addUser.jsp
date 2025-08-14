<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Add User</title>
    
    <script>
    function validateForm() {
        const idNumber = document.forms[0]["identity_number"].value;
        if (idNumber.length < 5) {
            alert("Identity Number must be at least 5 characters.");
            return false;
        }
        return true;
    }
</script>
    
    <style>
        body { font-family: Arial; padding: 20px; }
        form { max-width: 400px; margin: auto; }
        input, select { width: 100%; padding: 10px; margin: 10px 0; }
        input[type=submit] { background-color: #007BFF; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Add New User</h2>
    <form action="InsertUserServlet" method="post" onsubmit="return validateForm()">
        <input type="text" name="first_name" placeholder="first_name" required />
        <input type="text" name="last_name" placeholder="last_name" required />
        <input type="text" name="email" placeholder="email" />
        <select name="subscription_type" required>
            <option value="">subscription_type</option>
            <option value="Gold">Gold</option>
            <option value="Silver">Silver</option>
            <option value="Platinum">Platinum</option>
        </select>
        <input type="text" name="mobile" placeholder="mobile" required />
        <select name="gender" required>
            <option value="">Select Gender</option>
            <option value="Female">Female</option>
            <option value="Male">Male</option>
            <option value="Other">Other</option>
        </select>
        <input type="submit" value="Add User" />
    </form>
</body>
</html>
