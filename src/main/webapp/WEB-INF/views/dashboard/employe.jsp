<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="Espace employé"/>
</jsp:include>
    <main class="container py-4">
        <h1>Espace employé</h1>
        <p>Bienvenue, <c:out value="${sessionScope.employePrenom}"/> <c:out value="${sessionScope.employeNom}"/>.</p>
        <c:if test="${not empty dashboardSummary}">
            <p>
                En attente : <strong>${dashboardSummary.pending}</strong>
                | Acceptées : <strong>${dashboardSummary.accepted}</strong>
                | Refusées : <strong>${dashboardSummary.rejected}</strong>
            </p>
        </c:if>
        <p>
            <a href="${pageContext.request.contextPath}/employee/leave-history">
                Consulter mon historique
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/employee/leave-requests">
                Mes demandes de congé
            </a>
        </p>
    </main>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
