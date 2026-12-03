<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="Espace employé"/>
</jsp:include>

<main class="container py-4 py-md-5">
    <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3 mb-4">
        <div>
            <h1 class="h3 fw-bold mb-1" style="letter-spacing: -0.02em;">Espace employé</h1>
            <p class="text-muted small mb-0">
                Bienvenue, <c:out value="${sessionScope.employePrenom}"/> <c:out value="${sessionScope.employeNom}"/>.
            </p>
        </div>
        <a href="${pageContext.request.contextPath}/employee/leave-requests/new"
           class="btn btn-primary d-inline-flex align-items-center gap-2">
            <i class="bi bi-plus-lg"></i>
            <span>Nouvelle demande</span>
        </a>
    </div>

    <c:if test="${not empty dashboardSummary}">
        <div class="row g-3 mb-4">
            <div class="col-12 col-md-4">
                <div class="gc-kpi-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="gc-kpi-label">En attente</div>
                        <div class="gc-kpi-value">${dashboardSummary.pending}</div>
                    </div>
                    <span class="gc-icon-box" style="background-color: #fef3c7; color: #d97706;">
                        <i class="bi bi-hourglass-split"></i>
                    </span>
                </div>
            </div>
            <div class="col-12 col-md-4">
                <div class="gc-kpi-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="gc-kpi-label">Acceptées</div>
                        <div class="gc-kpi-value">${dashboardSummary.accepted}</div>
                    </div>
                    <span class="gc-icon-box" style="background-color: #dcfce7; color: #16a34a;">
                        <i class="bi bi-check2-circle"></i>
                    </span>
                </div>
            </div>
            <div class="col-12 col-md-4">
                <div class="gc-kpi-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="gc-kpi-label">Refusées</div>
                        <div class="gc-kpi-value">${dashboardSummary.rejected}</div>
                    </div>
                    <span class="gc-icon-box" style="background-color: #fee2e2; color: #dc2626;">
                        <i class="bi bi-x-circle"></i>
                    </span>
                </div>
            </div>
        </div>
    </c:if>

    <h2 class="h6 text-uppercase text-muted fw-semibold mb-3" style="letter-spacing: 0.04em;">
        Accès rapide
    </h2>
    <div class="row g-3">
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/employee/leave-requests" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-journal-text"></i></span>
                    <div>
                        <div class="fw-semibold">Mes demandes de congé</div>
                        <div class="small text-muted">Suivre, modifier ou annuler mes demandes en cours</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/employee/leave-history" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-clock-history"></i></span>
                    <div>
                        <div class="fw-semibold">Consulter mon historique</div>
                        <div class="small text-muted">Voir l'ensemble de mes congés passés</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>