<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
    <title>Add Trainer</title>
    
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
        input[type=submit] { background-color: #0056b3; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Add New Trainer</h2>
    <form action="InsertTrainerServlet" method="post" onsubmit="return validateForm()">
        <input type="text" name="first_name" placeholder="first_name" required />
        <input type="text" name="last_name" placeholder="last_name" required />
        <input type="text" name="email" placeholder="Email" required />
        <input type="text" name="days" placeholder="Days (e.g., Mon/Wed/Fri)" required />
        <input type="text" name="duration" placeholder="Duration (e.g., 1 Hour)" required />
        <select name="sets" required>
            <option value="">Select preferd Sets</option>
            <option value="Bisep">Bisep</option>
            <option value="chest">Chest</option>
            <option value="legs">Legs</option>
            <option value="back">back</option>
        </select>
        <input type="text" name="identity_number" placeholder="Identity Number" required />
        
        <input type="submit" value="Add Trainer" />
    </form>
</body>
</html>
