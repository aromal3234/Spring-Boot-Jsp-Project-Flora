
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Edit Flower</h3>

            <div class="form-card">

                <form action="${pageContext.request.contextPath}/flowers/update/${flower.flowerId}"
                      method="post">

                    <div class="mb-3">

                        <label>Flower ID</label>

                        <input type="text"
                               value="${flower.flowerId}"
                               class="form-control"
                               readonly>

                    </div>

                    <div class="mb-3">

                        <label>Flower Name</label>

                        <input type="text"
                               name="flowerName"
                               value="${flower.flowerName}"
                               class="form-control"
                               required>

                    </div>

                    <div class="mb-3">

                        <label>Description</label>

                        <textarea name="description"
                                  class="form-control"
                                  rows="3">${flower.description}</textarea>

                    </div>

                    <div class="mb-3">

                        <label>Price Per Unit</label>

                        <input type="number"
                               name="pricePerUnit"
                               value="${flower.pricePerUnit}"
                               min="0.01"
                               step="0.01"
                               class="form-control"
                               required>

                    </div>

                    <div class="mb-3">

                        <label>Unit</label>

                        <select name="unit" class="form-select" required>

                            <option value="bunch"
                                ${flower.unit == 'bunch' ? 'selected' : ''}>
                                Bunch
                            </option>

                            <option value="kg"
                                ${flower.unit == 'kg' ? 'selected' : ''}>
                                Kg
                            </option>

                            <option value="piece"
                                ${flower.unit == 'piece' ? 'selected' : ''}>
                                Piece
                            </option>

                        </select>

                    </div>

                    <div class="mb-3">

                        <label>Image URL</label>

                        <input type="text"
                               name="imageUrl"
                               value="${flower.imageUrl}"
                               class="form-control">

                    </div>

                    <button type="submit" class="btn btn-flora">
                        Update Flower
                    </button>

                    <a href="${pageContext.request.contextPath}/flowers"
                       class="btn btn-secondary">
                        Cancel
                    </a>

                </form>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>
