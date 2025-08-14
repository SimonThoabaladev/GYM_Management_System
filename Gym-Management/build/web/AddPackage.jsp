<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add New Loan Type</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            padding: 40px;
        }

        h2 {
            color: #333;
            text-align: center;
        }

        form {
            background-color: #fff;
            padding: 30px;
            border-radius: 12px;
            max-width: 500px;
            margin: auto;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #444;
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            box-sizing: border-box;
        }

        textarea {
            height: 100px;
            resize: vertical;
        }

        input[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 12px 20px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        
            .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 95%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background-color: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            z-index: 1000; /* Makes sure it stays above other elements */
        }

        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: #333;
        }
        
        .nav-links {
            display: flex;
            gap: 40px;
            align-items: center;
        }
        
        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
            padding: 0 10px;
        }
       
    </style>
</head>
<body>
        <div class="navbar">
        <div class="logo">
        <img src="images/Logo.png" alt="GymMaster Logo" style="height: 80px;">
        </div>

        <div class="nav-links">
        <a href="index.html">HOME</a>
        <div class="dropdown">
        <a href="#">PRICING</a>
        <div class="dropdown-content">
        <p><strong>Platinum:</strong> M800/month</p>
        <p><strong>Gold:</strong> M500/month</p>
        <p><strong>Silver:</strong> M300/month</p>
        </div>
         </div>

        <a href="#" onclick="loadContactForm()">CONTACT</a> <!-- Updated link to trigger form load -->
        <a class="login-btn" href="Login.jsp">LOGIN</a>
        </div>
    </div>

<h2>Add Package</h2>

<form action="AddPackageAction.jsp" method="POST">
    <label for="packagetitle">Package Title:</label>
    <input type="text" id="packagetitle" name="packagetitle" required>

    <label for="packagefee">Package Fee:</label>
    <input type="number" id="packagefee" name="packagefee" step="0.01" required>

    <label for="packagedescription">Package Description:</label>
    <textarea id="packagedescription" name="packagedescription" required></textarea>

    <input type="submit" value="Add Package">
</form>

</body>
</html>
