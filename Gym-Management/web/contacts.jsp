<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Contact Us - GymMaster</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
            background: url('background.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        .contact-container {
            max-width: 900px;
            margin: 80px auto;
            padding: 40px;
            background-color: #2c3e50;
            color: white;
            border-radius: 10px;
        }

        h2 {
            text-align: center;
            font-family: 'Georgia', serif;
            font-size: 32px;
            margin-bottom: 30px;
        }

        form {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
        }

        .form-left, .form-right {
            width: 48%;
        }

        input[type="text"], input[type="email"], textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: none;
            border-radius: 4px;
            font-size: 16px;
        }

        textarea {
            height: 150px;
            resize: none;
        }

        .submit-btn {
            display: block;
            width: 100%;
            background-color: #34495e;
            color: black;
            font-size: 18px;
            padding: 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }

        .submit-btn:hover {
            background-color: #34495e;
        }
     

    </style>
</head>
<body>

    <div class="contact-container">
        <h2>Contact <span style="font-style: italic;">Us</span></h2>
        <form action="ContactServlet" method="post">
            <div class="form-left">
                <input type="text" name="name" placeholder="Name" required>
                <input type="email" name="email" placeholder="Email" required>
                <input type="text" name="subject" placeholder="Subject" required>
            </div>
            <div class="form-right">
                <textarea name="message" placeholder="Message" required></textarea>
            </div>
            <div style="width: 100%; margin-top: 20px;">
                <button type="submit" class="submit-btn">Send Message</button>
            </div>
        </form>
    </div>

</body>
</html>
