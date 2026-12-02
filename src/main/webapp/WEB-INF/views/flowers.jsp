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
                    <h3>My Flowers</h3>
                    <p class="text-muted">
                        Manage your flower catalogue.
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/flowers/add"
                   class="btn btn-flora">
                    <i class="bi bi-plus-lg"></i> Add Flower
                </a>

            </div>

            <div class="table-card table-responsive">

                <table class="table table-hover">

                    <thead>
                        <tr>
                            <th>Image</th>
                            <th>ID</th>
                            <th>Flower Name</th>
                            <th>Description</th>
                            <th>Price Per Unit</th>
                            <th>Unit</th>
                            <th>Actions</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach items="${flowers}" var="flower">

                            <tr>

                                <td>
                                    <img src="${empty flower.imageUrl ? 'https://via.placeholder.com/80x80?text=Flower' : flower.imageUrl}"
                                         alt="${flower.flowerName}"
                                         style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                                </td>

                                <td>${flower.flowerId}</td>

                                <td>${flower.flowerName}</td>

                                <td>${flower.description}</td>

                                <td>₹${flower.pricePerUnit}</td>

                                <td>${flower.unit}</td>

                                <td>

                                    <a href="${pageContext.request.contextPath}/flowers/edit/${flower.flowerId}"
                                       class="btn btn-sm btn-warning">
                                        Edit
                                    </a>

                                    <form action="${pageContext.request.contextPath}/flowers/delete/${flower.flowerId}"
                                          method="post"
                                          class="d-inline"
                                          onsubmit="return confirm('Delete this flower?')">

                                        <button type="submit"
                                                class="btn btn-sm btn-danger">
                                            Delete
                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>

                        <c:if test="${empty flowers}">

                            <tr>
                                <td colspan="7" class="text-center">
                                    No flowers added yet.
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