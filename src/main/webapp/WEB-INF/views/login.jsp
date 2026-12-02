
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Flora | Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/flora.css">
</head>

<body class="auth-body">

<div class="auth-card">

    <h1 class="text-center flora-logo">
        <i class="bi bi-flower1"></i> FLORA
    </h1>

    <h3 class="text-center">Welcome Back!</h3>
    <p class="text-center text-muted">
        Login to manage your flower farm
    </p>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <div class="mb-3">
            <label>Email Address</label>
            <input type="email" name="email"
                   class="form-control"
                   placeholder="Enter email" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password"
                   class="form-control"
                   placeholder="Enter password" required>
        </div>

        <div class="text-end mb-3">
            <a href="${pageContext.request.contextPath}/forgot-password">
                Forgot Password?
            </a>
        </div>

        <button type="submit" class="btn btn-flora w-100">
            Login
        </button>

    </form>

    <p class="text-center mt-3">
        Don't have an account?
        <a href="${pageContext.request.contextPath}/register">
            Register
        </a>
    </p>

</div>

</body>
</html>
