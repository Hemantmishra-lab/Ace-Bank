<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Get Started | AceBank Lite</title>

    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #1e3a8a;
            --secondary: #fbbf24;
            --success: #22c55e;
            --text-dark: #0f172a;
            --text-muted: #64748b;
            --bg-body: #f8fafc;
            --white: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Plus Jakarta Sans', sans-serif;
        }

        body {
            background: var(--bg-body);
            background-image:
                radial-gradient(at 0% 0%, rgba(30, 58, 138, 0.05) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(251, 191, 36, 0.08) 0px, transparent 50%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .signup-container {
            width: 100%;
            max-width: 550px;
            animation: fadeInScale 0.6s ease-out;
        }

        @keyframes fadeInScale {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }

        /* Brand Header */
        .brand {
            text-align: center;
            margin-bottom: 2rem;
        }

        .brand h1 {
            font-size: 2rem;
            font-weight: 800;
            color: var(--primary);
        }

        .brand h1 span {
            color: var(--secondary);
        }

        /* Card Style */
        .form-card {
            background: var(--white);
            padding: 3rem;
            border-radius: 24px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.05);
            border: 1px solid #e2e8f0;
        }

        .form-header {
            text-align: center;
            margin-bottom: 2.5rem;
        }

        .form-header h2 {
            font-size: 1.75rem;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }

        .form-header p {
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        /* Grid for Name */
        .name-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        label {
            display: block;
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
            padding-left: 4px;
        }

        input {
            width: 100%;
            padding: 14px 16px;
            border-radius: 12px;
            border: 1.5px solid #e2e8f0;
            font-size: 1rem;
            transition: all 0.3s ease;
            outline: none;
            background: #fcfdfe;
        }

        input:focus {
            border-color: var(--primary);
            background: #fff;
            box-shadow: 0 0 0 4px rgba(30, 58, 138, 0.1);
        }

        /* Password Hint */
        .hint {
            font-size: 0.75rem;
            color: var(--text-muted);
            margin-top: 5px;
            display: block;
        }

        /* Submit Button */
        .btn-submit {
            width: 100%;
            padding: 16px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            background: #1e40af;
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(30, 58, 138, 0.2);
        }

        .footer-text {
            text-align: center;
            margin-top: 2rem;
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        .footer-text a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 700;
        }

        .top-nav {
            position: absolute;
            top: 30px;
            right: 40px;
        }

        .btn-login {
            text-decoration: none;
            color: var(--primary);
            font-weight: 600;
            font-size: 0.9rem;
            padding: 8px 20px;
            border: 1.5px solid var(--primary);
            border-radius: 50px;
            transition: all 0.3s;
        }

        .btn-login:hover {
            background: var(--primary);
            color: white;
        }

        @media (max-width: 600px) {
            .name-row { grid-template-columns: 1fr; }
            .form-card { padding: 2rem 1.5rem; }
            .top-nav { position: static; text-align: center; margin-bottom: 20px; }
        }
    </style>
</head>

<body>

<div class="top-nav">
    <a href="login.jsp" class="btn-login">Already have an account? Login</a>
</div>

<div class="signup-container">
    <div class="brand">
        <h1>Ace<span>Bank</span></h1>
    </div>

    <main class="form-card">
        <div class="form-header">
            <h2>Create Account</h2>
            <p>Join thousands of users managing money smarter.</p>
        </div>

        <form action="signup" method="POST" id="signup-form">
            <div class="name-row">
                <div class="form-group">
                    <label for="firstName">First Name</label>
                    <input type="text" name="firstName" id="firstName" placeholder="John" required>
                </div>
                <div class="form-group">
                    <label for="lastName">Last Name</label>
                    <input type="text" name="lastName" id="lastName" placeholder="Doe" required>
                </div>
            </div>

            <div class="form-group">
                <label for="aadharNumber">Aadhar Number</label>
                <input type="text" name="aadharNumber" id="aadharNumber"
                       placeholder="1234 5678 9012" maxlength="12" required>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" name="email" id="email"
                       placeholder="name@example.com" required>
            </div>

            <div class="form-group">
                <label for="password">Security Password</label>
                <input type="password" name="password" id="password"
                       placeholder="••••••••••" minlength="10" required>
                <span class="hint">Must be at least 10 characters for better security.</span>
            </div>

            <button type="submit" class="btn-submit" id="submit-btn">Create Secure Account</button>
        </form>

        <p class="footer-text">
            By signing up, you agree to our <a href="#">Terms of Service</a>.
        </p>
    </main>
</div>

</body>
</html>