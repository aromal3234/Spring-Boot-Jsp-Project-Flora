<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>Edit Profile</h3>

            <div class="form-card">

                <form action="${pageContext.request.contextPath}/profile/update"
                      method="post">

                    <div class="mb-3">
                        <label>Full Name</label>
                        <input type="text" name="name"
                               value="${farmer.farmerName}"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Email</label>
                        <input type="email" name="email"
                               value="${farmer.email}"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Phone Number</label>
                        <input type="text" name="phone"
                               value="${farmer.phone}"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Farm Name</label>
                        <input type="text" name="farmName"
                               value="${farmer.farmName}"
                               class="form-control">
                    </div>

                    <div class="mb-3">
                        <label>Farm Location</label>
                        <textarea name="location"
                                  class="form-control">${farmer.address}</textarea>
                    </div>

                    <button class="btn btn-flora">
                        Save Changes
                    </button>

                    <a href="${pageContext.request.contextPath}/profile"
                       class="btn btn-secondary">
                        Cancel
                    </a>

                </form>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>