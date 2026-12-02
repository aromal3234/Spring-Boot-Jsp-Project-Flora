<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <div class="d-flex justify-content-between align-items-center mb-4">

                <div>
                    <h3>Flower Orders</h3>
                    <p class="text-muted">
                        View and manage all incoming orders.
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/orders/add"
                   class="btn btn-flora">
                    <i class="bi bi-plus-lg"></i> Create Order
                </a>

            </div>

            <div class="table-card table-responsive">

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Contact</th>
                            <th>Order Date</th>
                            <th>Required Date</th>
                            <th>Total Amount</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${orders}" var="order">

                            <tr>

                                <td>#${order.orderId}</td>

                                <td>${order.customerName}</td>

                                <td>${order.customerPhone}</td>

                                <td>${order.orderDate}</td>

                                <td>${order.deliveryDate}</td>

                                <td>₹${order.totalAmount}</td>

                                <td>
                                    <span class="badge bg-info text-dark">
                                        ${order.orderStatus}
                                    </span>
                                </td>

                                <td>
                                    <a href="${pageContext.request.contextPath}/orders/details/${order.orderId}"
                                       class="btn btn-primary btn-sm me-1"
                                       title="Order Details">
                                        <i class="bi bi-eye"></i>
                                    </a>

                                    <a href="${pageContext.request.contextPath}/orders/status/${order.orderId}"
                                       class="btn btn-warning btn-sm"
                                       title="Update Status">
                                        <i class="bi bi-arrow-repeat"></i>
                                    </a>
                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty orders}">
                            <tr>
                                <td colspan="8" class="text-center">
                                    No orders found.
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