<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Update Flower Stock</h3>

            <div class="form-card">

                <form action="${pageContext.request.contextPath}/inventory/update"
                      method="post">

                    <input type="hidden" name="inventoryId"
                           value="${inventory.inventoryId}">

                    <div class="mb-3">

                        <label>Flower Name</label>

                        <input type="text"
                               value="${inventory.flower.flowerName}"
                               class="form-control" readonly>

                    </div>

                    <div class="mb-3">

                        <label>Current Stock</label>

                        <input type="number"
                               value="${inventory.quantityAvailable}"
                               class="form-control" readonly>

                    </div>

                    <div class="mb-3">

                        <label>New Stock Quantity</label>

                        <input type="number"
                               name="quantity"
                               min="0"
                               step="0.01"
                               class="form-control"
                               required>

                    </div>

                    <div class="mb-3">

                        <label>Unit</label>

                        <input type="text"
                               value="${inventory.flower.unit}"
                               class="form-control" readonly>

                    </div>

                    <button type="submit" class="btn btn-flora">
                        Update Stock
                    </button>

                    <a href="${pageContext.request.contextPath}/inventory"
                       class="btn btn-secondary">
                        Cancel
                    </a>

                </form>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>