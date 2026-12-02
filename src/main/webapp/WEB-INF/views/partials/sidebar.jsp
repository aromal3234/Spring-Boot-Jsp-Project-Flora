
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<aside class="sidebar">

    <a class="brand" href="${pageContext.request.contextPath}/dashboard">
        <i class="bi bi-flower1"></i>
        <span>FLORA</span>
    </a>

    <p class="menu-heading">MAIN MENU</p>

    <a href="${pageContext.request.contextPath}/dashboard"
       class="nav-item">
        <i class="bi bi-grid"></i> Dashboard
    </a>

    <a href="${pageContext.request.contextPath}/flowers"
       class="nav-item">
        <i class="bi bi-flower2"></i> My Flowers
    </a>

    <a href="${pageContext.request.contextPath}/inventory"
       class="nav-item">
        <i class="bi bi-box-seam"></i> Inventory
    </a>

    <a href="${pageContext.request.contextPath}/orders"
       class="nav-item">
        <i class="bi bi-receipt"></i> Orders
    </a>

    <p class="menu-heading mt-4">ACCOUNT</p>

    <a href="${pageContext.request.contextPath}/profile"
       class="nav-item">
        <i class="bi bi-person"></i> My Profile
    </a>

    <a href="${pageContext.request.contextPath}/change-password"
       class="nav-item">
        <i class="bi bi-lock"></i> Change Password
    </a>

    <a href="${pageContext.request.contextPath}/logout"
       class="nav-item logout">
        <i class="bi bi-box-arrow-left"></i> Logout
    </a>

</aside>
