<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="Espace administrateur"/>
</jsp:include>
    <main class="container py-4">
        <h1>Espace administrateur</h1>
        <p>Bienvenue, <c:out value="${sessionScope.employePrenom}"/> <c:out value="${sessionScope.employeNom}"/>.</p>
        <c:if test="${not empty dashboardSummary}">
            <p>
                Employés actifs : <strong>${dashboardSummary.activeEmployees}</strong>
                | Types actifs : <strong>${dashboardSummary.activeLeaveTypes}</strong>
                | Demandes en attente : <strong>${dashboardSummary.pending}</strong>
            </p>
        </c:if>
        <p>
            <a href="${pageContext.request.contextPath}/admin/leave-history">
                Consulter tout l'historique
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/admin/employees">
                Gérer les employés
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/admin/departments">
                Gérer les départements
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/admin/leave-types">
                Gérer les types de congé
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/admin/balances">
                Gérer les soldes de congé
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/employee/leave-requests">
                Mes demandes de congé
            </a>
        </p>
        <p>
            <a href="${pageContext.request.contextPath}/admin/leave-requests">
                Valider les demandes de congé
            </a>
        </p>
    </main>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
