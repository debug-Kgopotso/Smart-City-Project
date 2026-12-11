<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Smart City Reporting</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f8f9fa;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .register-container {
            background: white;
            border-radius: 20px;
            padding: 45px 40px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            width: 480px;
            border: 1px solid #f0f0f0;
        }
        .register-header { text-align: center; margin-bottom: 30px; }
        .register-header h1 { color: #2d2d2d; font-size: 26px; font-weight: 700; }
        .register-header h1 span { color: #e67e22; }
        .register-header p { color: #7f8c8d; font-size: 14px; margin-top: 5px; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-weight: 600; margin-bottom: 6px; color: #2d2d2d; font-size: 13px; }
        .form-group input, .form-group select {
            width: 100%;
            padding: 11px 15px;
            border: 2px solid #ecf0f1;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #fafafa;
        }
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #e67e22;
            background: white;
        }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .btn-register {
            width: 100%;
            padding: 14px;
            background: #e67e22;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(230, 126, 34, 0.3);
        }
        .btn-register:hover { background: #d35400; transform: translateY(-2px); }
        .login-link { text-align: center; margin-top: 20px; font-size: 14px; color: #7f8c8d; }
        .login-link a { color: #e67e22; text-decoration: none; font-weight: 600; }
        .login-link a:hover { text-decoration: underline; }
        .error-message {
            background: #fdf2f2;
            color: #c0392b;
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 4px solid #c0392b;
            display: <%= request.getParameter("error") != null ? "block" : "none" %>;
        }
        .success-message {
            background: #eafaf1;
            color: #27ae60;
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 4px solid #27ae60;
            display: <%= request.getParameter("success") != null ? "block" : "none" %>;
        }
        .back-link { display: inline-block; margin-top: 15px; color: #7f8c8d; text-decoration: none; font-size: 13px; }
        .back-link:hover { color: #e67e22; }
        .divider { text-align: center; margin: 20px 0; color: #bdc3c7; font-size: 13px; }
        @media (max-width: 500px) { .register-container { padding: 30px 20px; width: 100%; } .form-row { grid-template-columns: 1fr; } }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <h1>📝 <span>Create Account</span></h1>
            <p>Join the Smart City community</p>
        </div>
        
        <%
            String error = request.getParameter("error");
            if (error != null) {
        %>
        <div class="error-message">❌ <%= error %></div>
        <%
            }
            String success = request.getParameter("success");
            if (success != null) {
        %>
        <div class="success-message">✅ Registration successful! <a href="login.jsp" style="color:#27ae60;font-weight:600;">Login here</a></div>
        <%
            }
        %>
        
        <form action="register" method="POST">
            <div class="form-row">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" placeholder="John Doe" required>
                </div>
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="johndoe" required>
                </div>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="john@email.com" required>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="••••••••" required>
                </div>
                <div class="form-group">
                    <label for="phone">Phone</label>
                    <input type="text" id="phone" name="phone" placeholder="+27 82 123 4567">
                </div>
            </div>
            <div class="form-group">
                <label for="role">Register as</label>
                <select id="role" name="role">
                    <option value="citizen">Citizen</option>
                    <option value="worker">Municipality Worker</option>
                </select>
            </div>
            <button type="submit" class="btn-register">Create Account</button>
        </form>
        
        <div class="divider">— or —</div>
        <div class="login-link">Already have an account? <a href="login.jsp">Login here</a></div>
        <div style="text-align:center;"><a href="index.html" class="back-link">← Back to Home</a></div>
    </div>
</body>
</html>