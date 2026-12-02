
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Create New Order</h3>
            <p class="text-muted">
                Enter the customer's details and flower requirements.
            </p>

            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger" role="alert">
                    ${errorMessage}
                </div>
            </c:if>

            <div class="form-card">

                <form action="${pageContext.request.contextPath}/orders/save"
                      method="post">

                    <h5>Customer Details</h5>

                    <div class="mb-3">
                        <label>Customer Name</label>
                        <input type="text" name="customerName"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Customer Phone</label>
                        <input type="tel" name="customerPhone"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Delivery Address</label>
                        <textarea name="deliveryAddress"
                                  class="form-control" required></textarea>
                    </div>

                    <div class="mb-3">
                        <label>Required Delivery Date</label>
                        <input type="date" name="deliveryDate"
                               class="form-control" required>
                    </div>

                    <hr>

                    <h5>Flower Requirements</h5>

                    <div id="flowerRows">

                        <div class="row g-2 mb-3 flower-row">

                            <div class="col-md-6">
                                <label>Flower</label>

                                <select name="flowerIds"
                                        class="form-select" required>

                                    <option value="">Select Flower</option>

                                    <c:forEach items="${flowers}" var="flower">
                                        <option value="${flower.flowerId}">
                                            ${flower.flowerName}
                                            (₹${flower.pricePerUnit}/${flower.unit})
                                        </option>
                                    </c:forEach>

                                </select>
                            </div>

                            <div class="col-md-4">
                                <label>Quantity</label>

                                <input type="number" name="quantities"
                                       class="form-control"
                                       min="0.01" step="0.01"
                                       placeholder="Quantity" required>
                            </div>

                            <div class="col-md-2 d-flex align-items-end">
                                <button type="button"
                                        class="btn btn-danger"
                                        onclick="removeFlower(this)">
                                    Remove
                                </button>
                            </div>

                        </div>

                    </div>

                    <button type="button"
                            class="btn btn-outline-success mb-3"
                            onclick="addFlowerRow()">
                        + Add Another Flower
                    </button>

                    <hr>

                    <div class="mb-3">
                        <label>Order Notes</label>
                        <textarea name="notes"
                                  class="form-control"
                                  placeholder="Additional requirements"></textarea>
                    </div>

                    <button type="submit" class="btn btn-flora">
                        Create Order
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

<script>

function addFlowerRow() {

    const container = document.getElementById("flowerRows");

    const firstRow = container.querySelector(".flower-row");

    const newRow = firstRow.cloneNode(true);

    newRow.querySelector("select").selectedIndex = 0;
    newRow.querySelector("input").value = "";

    container.appendChild(newRow);
}

function removeFlower(button) {

    const container = document.getElementById("flowerRows");

    if (container.querySelectorAll(".flower-row").length > 1) {
        button.closest(".flower-row").remove();
    } else {
        alert("At least one flower is required.");
    }
}

</script>