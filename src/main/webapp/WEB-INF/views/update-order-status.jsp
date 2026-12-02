
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Update Order Status</h3>

            <div class="form-card">

                <form action="${pageContext.request.contextPath}/orders/status/${order.orderId}"
                      method="post">

                    <div class="mb-3">

                        <label>Order ID</label>

                        <input type="text"
                               value="${order.orderId}"
                               class="form-control" readonly>

                    </div>

                    <div class="mb-3">

                        <label>Current Status</label>

                        <input type="text"
                               value="${order.orderStatus}"
                               class="form-control" readonly>

                    </div>

                    <div class="mb-3">

                        <label>New Status</label>

                        <select name="status"
                                class="form-select" required>

                            <option value="">Select Status</option>

                            <option value="PENDING">Pending</option>
                            <option value="PACKED">Packed</option>
                            <option value="SHIPPED">Shipped</option>
                            <option value="DELIVERED">Delivered</option>
                            <option value="CANCELLED">Cancelled</option>

                        </select>

                    </div>

                    <div class="mb-3">

                        <label>Remarks</label>

                        <textarea name="notes"
                                  class="form-control"
                                  rows="3">${order.notes}</textarea>

                    </div>

                    <button type="submit" class="btn btn-flora">
                        Update Status
                    </button>

                    <a href="${pageContext.request.contextPath}/orders"
                       class="btn btn-secondary">
                        Cancel
                    </a>

                </form>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>