<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GYMMASTER - Payment</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</head>
<body style="font-family: Arial, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0;">

<div style="display: flex;">
    <!-- Sidebar matching the dashboard -->
    <div style="width: 250px; background-color: #2c3e50; color: white; height: 100vh; padding: 20px;">
        <h1 style="color: #ecf0f1; border-bottom: 1px solid #34495e; padding-bottom: 10px;">GYMMASTER</h1>
        <h3 style="color: #bdc3c7;">Dashboard</h3>
        <ul style="list-style-type: none; padding-left: 0;">
            <li style="padding: 8px 0;"><a href="#" style="color: #ecf0f1; text-decoration: none;">Members</a></li>
            <li style="padding: 8px 0;"><a href="#" style="color: #ecf0f1; text-decoration: none;">Trainers</a></li>
            <li style="padding: 8px 0;"><a href="#" style="color: #ecf0f1; text-decoration: none;">Schedules</a></li>
            <li style="padding: 8px 0;"><a href="#" style="color: #ecf0f1; text-decoration: none;">Payments</a></li>
            <li style="padding: 8px 0;"><a href="#" style="color: #ecf0f1; text-decoration: none;">Reports</a></li>
            <li style="padding: 8px 0;"><a href="#" style="color: #ecf0f1; text-decoration: none;">Settings</a></li>
        </ul>
    </div>

    <!-- Main content area -->
    <div style="flex: 1; padding: 20px;">
        <div style="background-color: white; border-radius: 5px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.1);">
            <h2 style="color: #2c3e50; border-bottom: 1px solid #eee; padding-bottom: 10px;">Admin Dashboard</h2>
            <p style="color: #7f8c8d;">Welcome back! Manage your gym operations efficiently.</p>
            
            <!-- Payment question section -->
            <div style="margin-top: 30px;">
                <h3 style="color: #2c3e50;">Payment Type</h3>
                <p>Is this your first payment with us?</p>
                
                <div style="display: flex; gap: 20px; margin-top: 20px;">
                    <!-- First payment option -->
                    <div id="first-time-yes" style="flex: 1; border: 2px solid #e0e0e0; border-radius: 5px; padding: 20px; cursor: pointer; transition: all 0.3s;"
                         onclick="selectOption('yes')">
                        <input type="radio" name="firstPayment" id="firstPaymentYes" value="yes" style="display: none;">
                        <label for="firstPaymentYes" style="display: block; cursor: pointer;">
                            <i class="fas fa-user-plus" style="font-size: 24px; color: #3498db; margin-bottom: 10px;"></i><br>
                            <span style="font-weight: bold; color: #2c3e50;">Yes, first payment</span><br>
                            <span style="color: #7f8c8d; font-size: 14px;">You'll need to select a membership package</span>
                        </label>
                    </div>
                    
                    <!-- Renewal option -->
                    <div id="first-time-no" style="flex: 1; border: 2px solid #e0e0e0; border-radius: 5px; padding: 20px; cursor: pointer; transition: all 0.3s;"
                         onclick="selectOption('no')">
                        <input type="radio" name="firstPayment" id="firstPaymentNo" value="no" style="display: none;">
                        <label for="firstPaymentNo" style="display: block; cursor: pointer;">
                            <i class="fas fa-redo" style="font-size: 24px; color: #3498db; margin-bottom: 10px;"></i><br>
                            <span style="font-weight: bold; color: #2c3e50;">No, renewing/extending</span><br>
                            <span style="color: #7f8c8d; font-size: 14px;">Your existing membership details will be used</span>
                        </label>
                    </div>
                </div>
                
                <!-- Action buttons -->
                <div style="margin-top: 30px; display: flex; justify-content: space-between;">
                    <a href="home.jsp" style="text-decoration: none;">
                        <button style="padding: 10px 20px; background-color: #95a5a6; color: white; border: none; border-radius: 4px; cursor: pointer;">
                            Back to Dashboard
                        </button>
                    </a>
                    <button id="continueBtn" style="padding: 10px 20px; background-color: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer; opacity: 0.5;" disabled>
                        Continue
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function selectOption(value) {
        // Update visual selection
        document.getElementById('first-time-yes').style.borderColor = value === 'yes' ? '#3498db' : '#e0e0e0';
        document.getElementById('first-time-no').style.borderColor = value === 'no' ? '#3498db' : '#e0e0e0';
        
        // Set the radio button value
        document.getElementById('firstPayment' + (value === 'yes' ? 'Yes' : 'No')).checked = true;
        
        // Enable continue button
        document.getElementById('continueBtn').disabled = false;
        document.getElementById('continueBtn').style.opacity = 1;
        
        // Set the form action based on selection
        document.getElementById('continueBtn').onclick = function() {
            if(value === 'yes') {
                window.location.href = 'Payment.jsp';
            } else {
                window.location.href = 'searchpayment.jsp';
            }
        };
    }
</script>

</body>
</html>