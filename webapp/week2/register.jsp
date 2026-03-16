<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>New User Registration</title>
    <style>
        .form-container {
            width: 400px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        input {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
        }
        button {
            background: #d35400;
            color: white;
            padding: 10px 20px;
            border: none;
            cursor: pointer;
        }
    </style>
    <script>
        function validateForm() {
            let username = document.forms["registerForm"]["username"].value;
            let password = document.forms["registerForm"]["password"].value;
            let email = document.forms["registerForm"]["email"].value;
            let birthdate = document.forms["registerForm"]["birthdate"].value;

            // 用户名验证
            if (username === "") {
                alert("Username is required!");
                return false;
            }

            // 密码验证
            if (password === "" || password.length < 8) {
                alert("Password is required and must be at least 8 characters!");
                return false;
            }

            // 邮箱验证
            let emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (email === "" || !emailRegex.test(email)) {
                alert("Please enter a valid email!");
                return false;
            }

            // 出生日期验证
            let dateRegex = /^\d{4}-\d{2}-\d{2}$/;
            if (birthdate === "" || !dateRegex.test(birthdate)) {
                alert("Birthdate must be in yyyy-mm-dd format!");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
<div class="form-container">
    <h2>New User Registration!</h2>
    <form name="registerForm" method="POST" onsubmit="return validateForm()">
        <div class="form-group">
            <input type="text" name="username" placeholder="Username">
        </div>
        <div class="form-group">
            <input type="password" name="password" placeholder="password">
        </div>
        <div class="form-group">
            <input type="email" name="email" placeholder="Email">
        </div>
        <div class="form-group">
            <label>Gender:</label>
            <input type="radio" name="gender" value="male" checked> Male
            <input type="radio" name="gender" value="female"> Female
        </div>
        <div class="form-group">
            <input type="text" name="birthdate" placeholder="Date of Birth (yyyy-mm-dd)">
        </div>
        <button type="submit">Register</button>
    </form>
</div>
</body>
</html>