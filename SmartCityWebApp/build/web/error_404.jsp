<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Page Not Found</title>
    <meta charset="UTF-8">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f8f9fa; min-height: 100vh; display: flex; justify-content: center; align-items: center; }
        .error-container {
            background: white;
            padding: 50px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0,0,0,0.08);
            border: 1px solid #f0f0f0;
            max-width: 500px;
        }
        .error-icon { font-size: 64px; margin-bottom: 10px; }
        h1 { color: #2d2d2d; font-size: 28px; margin-bottom: 10px; }
        h1 span { color: #e67e22; }
        p { color: #7f8c8d; font-size: 16px; margin-bottom: 20px; }
        .btn {
            display: inline-block;
            padding: 12px 30px;
            background: #e67e22;
            color: white;
            text-decoration: none;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn:hover { background: #d35400; transform: translateY(-2px); }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">🔍</div>
        <h1>Page <span>Not Found</span></h1>
        <p>The page you are looking for does not exist or has been moved.</p>
        <a href="index.html" class="btn">← Back to Home</a>
    </div>
</body>
</html>