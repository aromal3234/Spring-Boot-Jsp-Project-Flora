
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flora - Change Password</title>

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
    padding: 20px;
}

.container {
    width: 100%;
    max-width: 450px;
    background: white;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

.logo {
    text-align: center;
    color: #27834b;
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 12px;
}

h2 {
    text-align: center;
    color: #333;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #777;
    font-size: 14px;
    margin-bottom: 25px;
}

.form-group {
    margin-bottom: 18px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-weight: bold;
    font-size: 14px;
    color: #333;
}

input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 14px;
}

input:focus {
    outline: none;
    border-color: #27834b;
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
}

button:hover {
    background: #1e683b;
}

.back-link {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #27834b;
    text-decoration: none;
}

.message {
    text-align: center;
    margin-bottom: 15px;
    color: #d93025;
}
</style>
</head>

<body>

<div class="container">

    <div class="logo">🌸 Flora</div>

    <h2>Change Password</h2>
    <p class="subtitle">Update your account password</p>

    <% if (request.getAttribute("error") != null) { %>
        <p class="message">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <% if (request.getAttribute("success") != null) { %>
        <p style="text-align:center;color:green;margin-bottom:15px;">
            <%= request.getAttribute("success") %>
        </p>
    <% } %>

    <form action="${pageContext.request.contextPath}/change-password"
          method="post">

        <div class="form-group">
            <label>Current Password</label>
            <input type="password" name="currentPassword"
                   placeholder="Enter current password" required>
        </div>

        <div class="form-group">
            <label>New Password</label>
            <input type="password" name="newPassword"
                   placeholder="Enter new password" required>
        </div>

        <div class="form-group">
            <label>Confirm New Password</label>
            <input type="password" name="confirmPassword"
                   placeholder="Confirm new password" required>
        </div>

        <button type="submit">Update Password</button>

    </form>

    <a class="back-link"
       href="${pageContext.request.contextPath}/dashboard">
       Back to Dashboard
    </a>

</div>

</body>
</html>
