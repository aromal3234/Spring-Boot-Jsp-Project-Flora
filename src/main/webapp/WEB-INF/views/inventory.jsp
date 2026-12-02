<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Inventory Management</h3>

            <p class="text-muted">
                Monitor and maintain your flower stock.
            </p>

            <div class="table-card table-responsive">

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Flower Name</th>
                            <th>Available Quantity</th>
                            <th>Unit</th>
                            <th>Last Updated</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${inventoryList}" var="item">

                            <tr>
                                <td>${item.inventoryId}</td>

                                <td>${item.flower.flowerName}</td>

                                <td>${item.quantityAvailable}</td>

                                <td>${item.flower.unit}</td>

                                <td>${item.lastUpdated}</td>

                                <td>
                                    <a href="${pageContext.request.contextPath}/inventory/update/${item.inventoryId}"
                                       class="btn btn-warning btn-sm">
                                        Update Stock
                                    </a>
                                </td>
                            </tr>

                        </c:forEach>

                        <c:if test="${empty inventoryList}">
                            <tr>
                                <td colspan="6" class="text-center">
                                    No inventory records available.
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