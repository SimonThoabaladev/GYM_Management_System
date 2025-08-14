<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>GYMMASTER - Admin Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f7fa;
            color: #333;
        }
        
        .header {
            background-color: #2c3e50;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
        }
        
        .logout-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        
        .container {
            display: flex;
            min-height: calc(100vh - 60px);
        }
        
        .sidebar {
            width: 250px;
            background-color: #34495e;
            color: white;
            padding: 20px 0;
        }
        
        .sidebar-menu {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        
        .sidebar-menu li {
            padding: 15px 25px;
            border-bottom: 1px solid #2c3e50;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .sidebar-menu li:hover {
            background-color: #2c3e50;
        }
        
        .sidebar-menu li.active {
            background-color: #3498db;
        }
        
        .main-content {
            flex: 1;
            padding: 30px;
        }
        
        .vertical-button-grid {
            display: flex;
            flex-direction: column;
            gap: 15px;
            max-width: 600px;
            margin: 0 auto;
        }
        
        .grid-button {
            background-color: white;
            border: none;
            border-radius: 8px;
            padding: 15px 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            cursor: pointer;
            text-align: left;
            display: flex;
            align-items: center;
            width: 100%;
        }
        
        .grid-button:hover {
            transform: translateX(5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            background-color: #3498db;
            color: white;
        }
        
        .grid-button:hover .button-icon,
        .grid-button:hover h3 {
            color: white;
        }
        
        .grid-button h3 {
            margin: 0 0 0 15px;
            color: #2c3e50;
            font-size: 16px;
            flex-grow: 1;
        }
        
        .button-icon {
            font-size: 20px;
            color: #3498db;
            width: 30px;
            text-align: center;
        }
        
        .welcome-message {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }
        
        .button-arrow {
            color: #aaa;
            font-size: 14px;
        }
        
        .grid-button:hover .button-arrow {
            color: white;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
    <div class="header">
        <div class="logo">GYMMASTER</div>
        <a href="Logout.jsp" class="logout-btn">Logout</a>
    </div>
    
    <div class="container">
        <div class="sidebar">
            <ul class="sidebar-menu">
                <li class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</li>
                <button class="grid-button" onclick="location.href='Members.jsp'">
                    <i class="fas fa-users"></i>
                    <h3>Members</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                <button class="grid-button" onclick="location.href='Trainers.jsp'">
                    <i class="fas fa-dumbbell"></i>
                    <h3>Trainers</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
              
                <li><i class="fas fa-calendar-alt"></i> Schedules</li>
                <li><i class="fas fa-file-invoice-dollar"></i> Payments</li>
                <li><i class="fas fa-chart-bar"></i> Reports</li>
                <li><i class="fas fa-cog"></i> Settings</li>
            </ul>
        </div>
        
        <div class="main-content">
            <div class="welcome-message">
                <h2>Admin Dashboard</h2>
                <p>Welcome back! Manage your gym operations efficiently.</p>
            </div>
            
            <div class="vertical-button-grid">
                <button class="grid-button" onclick="location.href='AddPackage.jsp'">
                    <i class="fas fa-box-open button-icon"></i>
                    <h3>Add Package</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                
                <button class="grid-button" onclick="location.href='AddShift.jsp'">
                    <i class="fas fa-clock button-icon"></i>
                    <h3>Add Shift</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                
                <button class="grid-button" onclick="location.href='addUser.jsp'">
                    <i class="fas fa-user-plus button-icon"></i>
                    <h3>Add User</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                
                <button class="grid-button" onclick="location.href='addTrainer.jsp'">
                    <i class="fas fa-user-tie button-icon"></i>
                    <h3>Add Trainers</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                
                <button class="grid-button" onclick="location.href='ManagePayments.jsp'">
                    <i class="fas fa-money-bill-wave button-icon"></i>
                    <h3>Manage Payment</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                
                <button class="grid-button" onclick="location.href='AttendanceForm.jsp'">
                    <i class="fas fa-clipboard-check button-icon"></i>
                    <h3>Manage Attendance</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
                
                <button class="grid-button" onclick="location.href='reports.jsp'">
                    <i class="fas fa-chart-pie button-icon"></i>
                    <h3>Reports</h3>
                    <i class="fas fa-chevron-right button-arrow"></i>
                </button>
            </div>
        </div>
    </div>
    
    <script>
        // Highlight active menu item
        document.querySelectorAll('.sidebar-menu li').forEach(item => {
            item.addEventListener('click', function() {
                document.querySelectorAll('.sidebar-menu li').forEach(i => {
                    i.classList.remove('active');
                });
                this.classList.add('active');
            });
        });
    </script>
</body>
</html>