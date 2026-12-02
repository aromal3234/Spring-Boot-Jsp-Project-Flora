
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <div class="welcome-box">

                <h2>
                    Welcome,
                    <c:out value="${sessionScope.farmerName}" default="Farmer"/>! 🌸
                </h2>

                <p>Manage your flowers and orders easily.</p>

            </div>

            <!-- Dashboard Statistics -->

            <div class="row g-4 mt-3">

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-flower2"></i>
                        <h6>Total Flowers</h6>
                        <h2>${totalFlowers}</h2>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-box-seam"></i>
                        <h6>Available Stock</h6>
                        <h2>${availableStock}</h2>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-bag-plus"></i>
                        <h6>Total Orders</h6>
                        <h2>${totalOrders}</h2>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="stat-card">
                        <i class="bi bi-clock-history"></i>
                        <h6>Pending Orders</h6>
                        <h2>${pendingOrders}</h2>
                    </div>
                </div>

            </div>

            <!-- Quick Actions -->

            <h4 class="section-title mt-5">Quick Actions</h4>

            <div class="row g-3">

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/flowers/add"
                       class="quick-card">

                        <i class="bi bi-plus-circle"></i>
                        <h5>Add New Flower</h5>
                        <p>Add a flower to your catalogue.</p>

                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/inventory"
                       class="quick-card">

                        <i class="bi bi-box-seam"></i>
                        <h5>Manage Inventory</h5>
                        <p>Update your available stock.</p>

                    </a>
                </div>

                <div class="col-md-4">
                    <a href="${pageContext.request.contextPath}/orders"
                       class="quick-card">

                        <i class="bi bi-receipt"></i>
                        <h5>View Orders</h5>
                        <p>Check incoming flower orders.</p>

                    </a>
                </div>

            </div>

            <!-- Recent Orders -->

            <h4 class="section-title mt-5">Recent Orders</h4>

            <div class="table-responsive table-card">

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer Name</th>
                            <th>Delivery Date</th>
                            <th>Total Amount</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${recentOrders}" var="order">

                            <tr>

                                <td>#${order.orderId}</td>

                                <td>${order.customerName}</td>

                                <td>${order.deliveryDate}</td>

                                <td>₹${order.totalAmount}</td>

                                <td>
                                    <span class="badge bg-success">
                                        ${order.orderStatus}
                                    </span>
                                </td>

                                <td>
                                    <a href="${pageContext.request.contextPath}/orders/details/${order.orderId}"
                                       class="btn btn-sm btn-info">
                                        View
                                    </a>
                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty recentOrders}">

                            <tr>
                                <td colspan="6" class="text-center">
                                    No recent orders available.
                                </td>
                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>
