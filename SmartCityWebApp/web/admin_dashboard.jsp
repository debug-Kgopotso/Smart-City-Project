<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String fullName = (String) session.getAttribute("fullName");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <meta charset="UTF-8">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f8f9fa; }
        .header {
            background: white;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #e67e22;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        .header h1 { font-size: 24px; color: #2d2d2d; }
        .header h1 span { color: #e67e22; }
        .header-user { display: flex; align-items: center; gap: 20px; }
        .header-user span { color: #2d2d2d; font-weight: 500; }
        .header-user a {
            color: #e67e22;
            text-decoration: none;
            padding: 8px 20px;
            border: 2px solid #e67e22;
            border-radius: 25px;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        .header-user a:hover { background: #e67e22; color: white; }
        .container { max-width: 1200px; margin: 40px auto; padding: 0 20px; }
        .welcome-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 2px 15px rgba(0,0,0,0.06);
            text-align: center;
            border: 1px solid #f0f0f0;
        }
        .welcome-card h2 { color: #2d2d2d; font-size: 28px; margin-bottom: 10px; }
        .welcome-card h2 span { color: #e67e22; }
        .welcome-card p { color: #7f8c8d; font-size: 16px; margin-bottom: 5px; }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-top: 30px;
        }
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            text-align: center;
            border: 1px solid #f0f0f0;
        }
        .stat-card .number { font-size: 32px; font-weight: 700; color: #e67e22; }
        .stat-card .label { color: #7f8c8d; font-size: 14px; margin-top: 5px; }
        @media (max-width: 768px) {
            .header { padding: 15px 20px; flex-direction: column; gap: 10px; }
            .stats-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 500px) { .stats-grid { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
    <div class="header">
        <h1>⚙️ Smart <span>City</span></h1>
        <div class="header-user">
            <span>👋 Welcome, <%= fullName %></span>
            <a href="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="welcome-card">
            <h2>✅ Welcome to <span>Smart City Reporting</span></h2>
            <p>You are logged in as an <strong>Administrator</strong></p>
            <p style="font-size:14px; color:#95a5a6;">Manage users, incidents, and system settings</p>
        </div>
        
        <div class="stats-grid">
            <div class="stat-card"><div class="number">0</div><div class="label">Total Users</div></div>
            <div class="stat-card"><div class="number">0</div><div class="label">Total Incidents</div></div>
            <div class="stat-card"><div class="number">0</div><div class="label">Resolved</div></div>
            <div class="stat-card"><div class="number">0</div><div class="label">Pending</div></div>
        </div>
    </div>
</body>
</html>