
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Flora | Forgot Password</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/flora.css">
</head>

<body class="auth-body">

<div class="auth-card">

    <h2 class="flora-logo text-center">🌸 FLORA</h2>

    <h3>Forgot Password?</h3>

    <p class="text-muted">
        Enter your registered email address.
    </p>

    <form action="${pageContext.request.contextPath}/forgot-password"
          method="post">

        <label>Email Address</label>

        <input type="email" name="email"
               class="form-control mb-3" required>

        <button class="btn btn-flora w-100">
            Continue
        </button>

    </form>

    <a href="${pageContext.request.contextPath}/login">
        Back to Login
    </a>

</div>

</body>
</html>
