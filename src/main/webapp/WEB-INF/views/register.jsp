
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flora - Farmer Registration</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
    }

    body {
        background: #f3f7f3;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 30px 15px;
    }

    .register-container {
        width: 100%;
        max-width: 550px;
        background: white;
        padding: 35px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.08);
    }

    .logo {
        text-align: center;
        color: #27834b;
        font-size: 30px;
        font-weight: bold;
        margin-bottom: 8px;
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 8px;
    }

    .subtitle {
        text-align: center;
        color: #777;
        margin-bottom: 25px;
        font-size: 14px;
    }

    .form-group {
        margin-bottom: 16px;
    }

    label {
        display: block;
        margin-bottom: 7px;
        color: #333;
        font-weight: bold;
        font-size: 14px;
    }

    input, textarea {
        width: 100%;
        padding: 12px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        outline: none;
    }

    input:focus, textarea:focus {
        border-color: #27834b;
    }

    textarea {
        resize: vertical;
        min-height: 75px;
    }

    button {
        width: 100%;
        padding: 13px;
        background: #27834b;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        margin-top: 10px;
    }

    button:hover {
        background: #1e683b;
    }

    .login-link {
        text-align: center;
        margin-top: 20px;
        font-size: 14px;
    }

    .login-link a {
        color: #27834b;
        text-decoration: none;
        font-weight: bold;
    }

    .error {
        color: #d93025;
        text-align: center;
        margin-bottom: 12px;
    }
</style>
</head>

<body>

<div class="register-container">

    <div class="logo">🌸 Flora</div>

    <h2>Farmer Registration</h2>
    <p class="subtitle">Create your farmer account</p>

    <% if (request.getAttribute("error") != null) { %>
        <p class="error">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <form action="${pageContext.request.contextPath}/register"
          method="post">

        <div class="form-group">
            <label>Farmer Name</label>
            <input type="text" name="farmerName"
                   placeholder="Enter your full name" required>
        </div>

        <div class="form-group">
            <label>Farm Name</label>
            <input type="text" name="farmName"
                   placeholder="Enter your farm name">
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>
        </div>

        <div class="form-group">
            <label>Phone Number</label>
            <input type="tel" name="phone"
                   placeholder="Enter your phone number">
        </div>

        <div class="form-group">
            <label>Farm Address</label>
            <textarea name="address"
                      placeholder="Enter your farm address"></textarea>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Create a password" required>
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <input type="password" name="confirmPassword"
                   placeholder="Confirm your password" required>
        </div>

        <button type="submit">Create Account</button>

    </form>

    <div class="login-link">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login">Login</a>
    </div>

</div>

</body>
</html>
