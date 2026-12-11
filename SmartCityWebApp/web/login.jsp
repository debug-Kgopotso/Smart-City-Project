<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Smart City Reporting</title>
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
        }
        .login-container {
            background: white;
            border-radius: 20px;
            padding: 45px 40px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            width: 420px;
            border: 1px solid #f0f0f0;
        }
        .login-header { text-align: center; margin-bottom: 30px; }
        .login-header h1 { color: #2d2d2d; font-size: 26px; font-weight: 700; }
        .login-header h1 span { color: #e67e22; }
        .login-header p { color: #7f8c8d; font-size: 14px; margin-top: 5px; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; font-weight: 600; margin-bottom: 6px; color: #2d2d2d; font-size: 14px; }
        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ecf0f1;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #fafafa;
        }
        .form-group input:focus {
            outline: none;
            border-color: #e67e22;
            background: white;
            box-shadow: 0 0 0 3px rgba(230, 126, 34, 0.1);
        }
        .btn-login {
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
        .btn-login:hover { background: #d35400; transform: translateY(-2px); }
        .register-link { text-align: center; margin-top: 20px; font-size: 14px; color: #7f8c8d; }
        .register-link a { color: #e67e22; text-decoration: none; font-weight: 600; }
        .register-link a:hover { text-decoration: underline; }
        .error-message {
            background: #fdf2f2;
            color: #c0392b;
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 14px;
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
            font-size: 14px;
            border-left: 4px solid #27ae60;
            display: <%= request.getParameter("registered") != null ? "block" : "none" %>;
        }
        .back-link { display: inline-block; margin-top: 15px; color: #7f8c8d; text-decoration: none; font-size: 13px; }
        .back-link:hover { color: #e67e22; }
        .divider { text-align: center; margin: 20px 0; color: #bdc3c7; font-size: 13px; }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-header">
            <h1>🔐 <span>Login</span></h1>
            <p>Access your Smart City account</p>
        </div>
        
        <%
            String error = request.getParameter("error");
            if (error != null) {
        %>
        <div class="error-message">❌ Invalid username or password. Please try again.</div>
        <%
            }
            String registered = request.getParameter("registered");
            if (registered != null) {
        %>
        <div class="success-message">✅ Registration successful! Please login with your credentials.</div>
        <%
            }
        %>
        
        <form action="login" method="POST">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" placeholder="Enter your username" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>
            </div>
            <button type="submit" class="btn-login">Login</button>
        </form>
        
        <div class="divider">— or —</div>
        <div class="register-link">Don't have an account? <a href="register.jsp">Register here</a></div>
        <div style="text-align:center;"><a href="index.html" class="back-link">← Back to Home</a></div>
    </div>
</body>
</html>