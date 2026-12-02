<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Flower Details</h3>

            <div class="form-card">

                <h2>${flower.flowerName}</h2>

                <div class="text-center mb-4">
                    <img src="${empty flower.imageUrl ? 'https://via.placeholder.com/260x260?text=Flower' : flower.imageUrl}"
                         alt="${flower.flowerName}"
                         style="max-width: 260px; width: 100%; height: 260px; object-fit: cover; border-radius: 12px; box-shadow: 0 6px 18px rgba(0,0,0,0.08);">
                </div>

                <hr>

                <p>
                    <strong>Flower ID:</strong>
                    ${flower.flowerId}
                </p>

                <p>
                    <strong>Flower Name:</strong>
                    ${flower.flowerName}
                </p>

                <p>
                    <strong>Description:</strong>
                    ${flower.description}
                </p>

                <p>
                    <strong>Price Per Unit:</strong>
                    ₹${flower.pricePerUnit}
                </p>

                <p>
                    <strong>Unit:</strong>
                    ${flower.unit}
                </p>

                <p>
                    <strong>Available Stock:</strong>
                    ${flower.inventory.quantityAvailable}
                    ${flower.unit}
                </p>

                <p>
                    <strong>Reorder Level:</strong>
                    ${flower.inventory.reorderLevel}
                    ${flower.unit}
                </p>

                <p>
                    <strong>Created At:</strong>
                    ${flower.createdAt}
                </p>

                <a href="${pageContext.request.contextPath}/flowers/edit/${flower.flowerId}"
                   class="btn btn-warning">
                    Edit
                </a>

                <a href="${pageContext.request.contextPath}/flowers"
                   class="btn btn-secondary">
                    Back
                </a>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>