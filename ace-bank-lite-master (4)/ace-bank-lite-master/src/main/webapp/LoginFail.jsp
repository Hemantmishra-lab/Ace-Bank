<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Login Failed</title>
    <style>
        body { font-family: sans-serif; text-align: center; padding-top: 50px; }
        .error-box { border: 1px solid red; display: inline-block; padding: 20px; border-radius: 10px; background: #fff5f5; }
        a { color: blue; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <div class="error-box">
        <h2 style="color: red;">Invalid Account Number or Password!</h2>
        <p>Please check your credentials and try again.</p>
        <a href="login.jsp">Go Back to Login</a>
    </div>
</body>
</html>