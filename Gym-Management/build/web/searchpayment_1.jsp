<%-- 
    Document   : searchpayment
    Created on : May 3, 2025, 12:05:35 PM
    Author     : HP
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>GYMMASTER - Member Search</title>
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
            
            <!-- Search section -->
            <div style="margin-top: 30px;">
                <h3 style="color: #2c3e50;">Member Search</h3>
                <p>Search for a member by name, ID, or phone number</p>
                
                <!-- Search form -->
                <form action="searchResults.jsp" method="get" style="margin-top: 20px;">
                    <div style="display: flex; gap: 10px; margin-bottom: 20px;">
                        <div style="flex: 3; position: relative;">
                            <i class="fas fa-search" style="position: absolute; left: 10px; top: 10px; color: #7f8c8d;"></i>
                            <input type="text" name="searchQuery" placeholder="Enter name, ID or phone..." 
                                   style="width: 100%; padding: 8px 8px 8px 35px; border: 1px solid #ddd; border-radius: 4px;">
                        </div>
                        <button type="submit" style="flex: 1; padding: 8px; background-color: #3498db; color: white; border: none; border-radius: 4px; cursor: pointer;">
                            Search
                        </button>
                    </div>
                    
                    <!-- Search filters -->
                    <div style="display: flex; gap: 15px; margin-bottom: 20px;">
                        <div>
                            <label style="display: block; margin-bottom: 5px; color: #7f8c8d; font-size: 14px;">Search Type</label>
                            <select name="searchType" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                                <option value="all">All Members</option>
                                <option value="active">Active Members</option>
                                <option value="expired">Expired Members</option>
                                
                            </select>
                        </div>
                        <div>
                            <label style="display: block; margin-bottom: 5px; color: #7f8c8d; font-size: 14px;">Sort By</label>
                            <select name="sortBy" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                                <option value="name">Name (A-Z)</option>
                                <option value="name_desc">Name (Z-A)</option>
                                <option value="join_date">Join Date (Newest)</option>
                                <option value="join_date_old">Join Date (Oldest)</option>
                            </select>
                        </div>
                    </div>
                </form>
                
                
            </div>
        </div>
    </div>
</div>

</body>
</html>