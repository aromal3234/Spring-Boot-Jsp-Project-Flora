
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Add New Flower</h3>

            <p class="text-muted">
                Add a new flower to your farm catalogue.
            </p>

            <div class="form-card">

                <form action="${pageContext.request.contextPath}/flowers/save"
                      method="post">

                    <div class="mb-3">
                        <label>Flower Name</label>

                        <input type="text"
                               name="flowerName"
                               class="form-control"
                               placeholder="Enter flower name"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Description</label>

                        <textarea name="description"
                                  class="form-control"
                                  rows="3"
                                  placeholder="Enter flower description"></textarea>
                    </div>

                    <div class="mb-3">
                        <label>Price Per Unit (₹)</label>

                        <input type="number"
                               name="pricePerUnit"
                               class="form-control"
                               placeholder="Enter price"
                               min="0.01"
                               step="0.01"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Unit</label>

                        <select name="unit"
                                class="form-select"
                                required>

                            <option value="bunch">Bunch</option>
                            <option value="piece">Piece</option>
                            <option value="kg">Kilogram</option>
                            <option value="box">Box</option>

                        </select>
                    </div>

                    <div class="mb-3">
                        <label>Initial Stock Quantity</label>

                        <input type="number"
                               name="initialStock"
                               class="form-control"
                               placeholder="Enter available quantity"
                               min="0"
                               step="0.01"
                               value="0"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Image URL</label>

                        <input type="text"
                               name="imageUrl"
                               class="form-control"
                               placeholder="Enter flower image URL">
                    </div>

                    <button type="submit" class="btn btn-flora">
                        Save Flower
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
