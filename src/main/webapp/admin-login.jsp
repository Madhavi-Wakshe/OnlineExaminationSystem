<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login | Online Examination System</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #101c45, #2457a7, #56a8df);
    padding: 20px;
}

.container {
    width: 950px;
    max-width: 100%;
    min-height: 550px;
    display: flex;
    background: white;
    border-radius: 22px;
    overflow: hidden;
    box-shadow: 0 20px 60px rgba(0,0,0,0.3);
}

.left {
    width: 50%;
    background: linear-gradient(145deg, #142957, #287ac4);
    color: white;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    padding: 40px;
    text-align: center;
}

.icon {
    font-size: 85px;
    margin-bottom: 25px;
}

.left h1 {
    font-size: 30px;
    margin-bottom: 18px;
}

.left p {
    line-height: 1.8;
    color: #e1efff;
    font-size: 16px;
}

.right {
    width: 50%;
    padding: 65px 50px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.right h2 {
    color: #142957;
    font-size: 32px;
    margin-bottom: 10px;
}

.subtitle {
    color: #777;
    margin-bottom: 30px;
}

label {
    display: block;
    margin-bottom: 9px;
    font-weight: 600;
    color: #25385d;
}

.input-field {
    width: 100%;
    padding: 15px;
    margin-bottom: 22px;
    border: 1px solid #d8dfeb;
    border-radius: 9px;
    outline: none;
    font-size: 15px;
}

.input-field:focus {
    border-color: #287ac4;
    box-shadow: 0 0 8px rgba(40,122,196,0.2);
}

.show-password {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-top: -10px;
    margin-bottom: 22px;
    color: #444;
}

.show-password input {
    width: auto;
}

button {
    width: 100%;
    padding: 16px;
    border: none;
    border-radius: 9px;
    background: linear-gradient(90deg, #174a9a, #3197dc);
    color: white;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    opacity: 0.9;
}

.error {
    color: #dc3545;
    margin-bottom: 18px;
    font-size: 14px;
}

.success-note {
    color: #198754;
    margin-bottom: 18px;
    font-size: 14px;
}

.footer {
    margin-top: 30px;
    text-align: center;
    color: #999;
    font-size: 13px;
}

@media(max-width:650px) {
    .container {
        flex-direction: column;
    }

    .left, .right {
        width: 100%;
    }

    .left {
        padding: 35px 20px;
    }

    .right {
        padding: 40px 25px;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="left">

        <div class="icon">🎓</div>

        <h1>Online Examination System</h1>

        <p>
            Smart Examination Management Platform.
            Manage questions, students and examination
            results from one place.
        </p>

    </div>

    <div class="right">

        <h2>Admin Login</h2>

        <p class="subtitle">
            Welcome back! Please login to continue.
        </p>

        <% 
        String error = request.getParameter("error");

        if ("1".equals(error)) {
        %>
            <p class="error">Invalid username or password!</p>
        <%
        } else if ("2".equals(error)) {
        %>
            <p class="error">Database connection error! Check Eclipse Console.</p>
        <%
        }
        %>

        <form action="admin-login" method="post">

            <label>Username</label>

            <input
                class="input-field"
                type="text"
                name="username"
                placeholder="Enter admin username"
                required>

            <label>Password</label>

            <input
                class="input-field"
                type="password"
                name="password"
                id="password"
                placeholder="Enter your password"
                required>

            <div class="show-password">

                <input
                    type="checkbox"
                    id="showPassword"
                    onclick="togglePassword()">

                <label for="showPassword" style="margin:0;">
                    Show Password
                </label>

            </div>

            <button type="submit">LOGIN</button>

        </form>

        <div class="footer">
            © 2026 Online Examination System
            <br>
            All Rights Reserved.
        </div>

    </div>

</div>

<script>
function togglePassword() {

    let password = document.getElementById("password");

    password.type =
        password.type === "password" ? "text" : "password";
}
</script>

</body>
</html>