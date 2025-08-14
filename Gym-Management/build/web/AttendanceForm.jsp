<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Attendance Form</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: #f2f2f2;
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-container {
            background: white;
            border: 1px solid #ccc;
            padding: 30px 40px;
            border-radius: 10px;
            width: 350px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
            font-size: 24px;
        }

        select, input[type="date"], textarea {
            width: 100%;
            padding: 10px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }

        textarea {
            height: 80px;
            resize: none;
        }

        button {
            padding: 10px 30px;
            background-color: #f4f4f4;
            border: none;
            border-radius: 5px;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.3s;
        }

        button:hover {
            background-color: #ddd;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Attendence</h2>

        <form action="AttendanceServlet" method="post">
            <select name="name" required>
                <option value="">-----Select Name of User-----</option>
                <option value="John Doe">John Doe</option>
                <option value="Jane Smith">Jane Smith</option>
                <!-- Add more names dynamically from DB if needed -->
            </select>
            
            <select name="name" required>
                <option value="">-----Select Name of Trainer-----</option>
                <option value="John Doe">John Doe</option>
                <option value="Jane Smith">Jane Smith</option>
                <!-- Add more names dynamically from DB if needed -->
            </select>


            
        <input type="date" name="paymentDate" value="2018-12-04" required />


            <textarea name="remarks" placeholder="Enter remarks..."></textarea>

            <button type="submit">SAVE</button>
        </form>
    </div>
</body>
</html>
