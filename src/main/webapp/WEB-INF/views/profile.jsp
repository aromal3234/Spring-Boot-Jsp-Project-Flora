
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ include file="partials/head.jsp" %>

<div class="app-container">

    <%@ include file="partials/sidebar.jsp" %>

    <main class="main-content">

        <%@ include file="partials/topbar.jsp" %>

        <div class="content">

            <h3>My Profile</h3>

            <div class="form-card">

                <div class="text-center mb-4">

                    <i class="bi bi-person-circle profile-icon"></i>

                    <h4>${farmer.farmerName}</h4>

                    <p class="text-muted">Farmer Account</p>

                </div>

                <hr>

                <p><strong>Full Name:</strong> ${farmer.farmerName}</p>

                <p><strong>Email:</strong> ${farmer.email}</p>

                <p><strong>Phone:</strong> ${farmer.phone}</p>

                <p><strong>Farm Name:</strong> ${farmer.farmName}</p>

                <p><strong>Location:</strong> ${farmer.address}</p>

                <a href="${pageContext.request.contextPath}/profile/edit"
                   class="btn btn-flora">
                    Edit Profile
                </a>

            </div>

        </div>

        <%@ include file="partials/footer.jsp" %>

    </main>

</div>