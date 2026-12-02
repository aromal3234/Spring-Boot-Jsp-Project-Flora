
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Order Details</h3>

            <div class="form-card">

                <h4>Order #${order.orderId}</h4>

                <hr>

                <h5>Customer Information</h5>

                <p>
                    <strong>Customer:</strong>
                    ${order.customerName}
                </p>

                <p>
                    <strong>Contact Number:</strong>
                    ${order.customerPhone}
                </p>

                <p>
                    <strong>Delivery Address:</strong>
                    ${order.deliveryAddress}
                </p>

                <hr>

                <h5>Flower Information</h5>

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>Flower Name</th>
                            <th>Quantity</th>
                            <th>Price Per Unit</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${orderItems}" var="item">

                            <tr>
                                <td>${item.flower.flowerName}</td>

                                <td>
                                    ${item.quantity}
                                    ${item.flower.unit}
                                </td>

                                <td>₹${item.pricePerUnit}</td>

                                <td>₹${item.subtotal}</td>
                            </tr>

                        </c:forEach>

                        <c:if test="${empty orderItems}">
                            <tr>
                                <td colspan="4" class="text-center">
                                    No flower items found.
                                </td>
                            </tr>
                        </c:if>

                    </tbody>

                </table>

                <hr>

                <h5>Order Information</h5>

                <p>
                    <strong>Order Date:</strong>
                    ${order.orderDate}
                </p>

                <p>
                    <strong>Required Delivery Date:</strong>
                    ${order.deliveryDate}
                </p>

                <p>
                    <strong>Order Status:</strong>
                    ${order.orderStatus}
                </p>

                <p>
                    <strong>Total Amount:</strong>
                    ₹${order.totalAmount}
                </p>

                <p>
                    <strong>Notes:</strong>
                    ${order.notes}
                </p>

                <hr>

                <a href="${pageContext.request.contextPath}/orders"
                   class="btn btn-secondary">
                    Back to Orders
                </a>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>
