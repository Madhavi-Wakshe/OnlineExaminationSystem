<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Student Registration</title>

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
            background: linear-gradient(
                135deg, #142957, #318bd0
            );
        }

        .container {
            width: 420px;
            background: white;
            padding: 40px;
            border-radius: 18px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #142957;
            margin-bottom: 10px;
        }

        p {
            text-align: center;
            color: #777;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            font-weight: 600;
            color: #333;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-bottom: 18px;
            border: 1px solid #ddd;
            border-radius: 8px;
            outline: none;
        }

        input:focus {
            border-color: #318bd0;
        }

        button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            background: #174a9a;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #318bd0;
        }

        .link {
            text-align: center;
            margin-top: 20px;
        }

        .link a {
            color: #174a9a;
            text-decoration: none;
            font-weight: bold;
        }

        .message {
            text-align: center;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 8px;
        }

        .success {
            background: #e8f8ef;
            color: #16723b;
        }

        .error {
            background: #fdeaea;
            color: #b42318;
        }

    </style>

</head>

<body>

    <div class="container">

        <h2>Student Registration</h2>

        <p>Create your examination account</p>

        <% if ("1".equals(request.getParameter("success"))) { %>

            <div class="message success">
                Registration successful! You can now login.
            </div>

        <% } else if ("exists".equals(request.getParameter("error"))) { %>

            <div class="message error">
                Email already registered.
            </div>

        <% } else if ("1".equals(request.getParameter("error"))) { %>

            <div class="message error">
                Registration failed. Please try again.
            </div>

        <% } %>

        <form action="student-register" method="post">

            <label>Full Name</label>

            <input type="text"
                   name="name"
                   placeholder="Enter full name"
                   maxlength="100"
                   required>

            <label>Email Address</label>

            <input type="email"
                   name="email"
                   placeholder="Enter email address"
                   maxlength="100"
                   required>

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Create password"
                   minlength="6"
                   maxlength="100"
                   required>

            <label>Confirm Password</label>

            <input type="password"
                   name="confirmPassword"
                   placeholder="Confirm password"
                   minlength="6"
                   maxlength="100"
                   required>

            <button type="submit">
                Register Now
            </button>

        </form>

        <div class="link">

            Already registered?

            <a href="student-login.jsp">
                Login Here
            </a>

        </div>

    </div>

    <script>

        document.querySelector("form")
            .addEventListener("submit", function(event) {

                const password = document.querySelector(
                    '[name="password"]'
                ).value;

                const confirmPassword = document.querySelector(
                    '[name="confirmPassword"]'
                ).value;

                if (password !== confirmPassword) {
                    event.preventDefault();
                    alert("Passwords do not match!");
                }

            });

    </script>

</body>

</html>