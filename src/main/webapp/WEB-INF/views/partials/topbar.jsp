
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<header class="topbar">

    <div>
        <h4>${pageHeading}</h4>
        <small>Welcome to your Flora workspace</small>
    </div>

    <div class="user-info">
        <i class="bi bi-person-circle"></i>

        <span>
            <c:out value="${sessionScope.farmerName}"
                   default="Farmer"/>
        </span>
    </div>

</header>
