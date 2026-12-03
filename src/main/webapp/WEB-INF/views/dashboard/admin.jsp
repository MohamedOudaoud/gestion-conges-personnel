<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="Espace administrateur"/>
</jsp:include>

<main class="container py-4 py-md-5">
    <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-3 mb-4">
        <div>
            <h1 class="h3 fw-bold mb-1" style="letter-spacing: -0.02em;">Espace administrateur</h1>
            <p class="text-muted small mb-0">
                Bienvenue, <c:out value="${sessionScope.employePrenom}"/> <c:out value="${sessionScope.employeNom}"/>.
            </p>
        </div>
        <a href="${pageContext.request.contextPath}/admin/leave-requests"
           class="btn btn-primary d-inline-flex align-items-center gap-2">
            <i class="bi bi-check2-square"></i>
            <span>Validations</span>
        </a>
    </div>

    <c:if test="${not empty dashboardSummary}">
        <div class="row g-3 mb-4">
            <div class="col-12 col-md-4">
                <div class="gc-kpi-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="gc-kpi-label">Employés actifs</div>
                        <div class="gc-kpi-value">${dashboardSummary.activeEmployees}</div>
                    </div>
                    <span class="gc-icon-box">
                        <i class="bi bi-people"></i>
                    </span>
                </div>
            </div>
            <div class="col-12 col-md-4">
                <div class="gc-kpi-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="gc-kpi-label">Types actifs</div>
                        <div class="gc-kpi-value">${dashboardSummary.activeLeaveTypes}</div>
                    </div>
                    <span class="gc-icon-box" style="background-color: #f1f5f9; color: #475569;">
                        <i class="bi bi-tags"></i>
                    </span>
                </div>
            </div>
            <div class="col-12 col-md-4">
                <div class="gc-kpi-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="gc-kpi-label">Demandes en attente</div>
                        <div class="gc-kpi-value">${dashboardSummary.pending}</div>
                    </div>
                    <span class="gc-icon-box" style="background-color: #fef3c7; color: #d97706;">
                        <i class="bi bi-hourglass-split"></i>
                    </span>
                </div>
            </div>
        </div>
    </c:if>

    <h2 class="h6 text-uppercase text-muted fw-semibold mb-3" style="letter-spacing: 0.04em;">
        Supervision des congés
    </h2>
    <div class="row g-3 mb-4">
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/admin/leave-requests" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-check2-square"></i></span>
                    <div>
                        <div class="fw-semibold">Valider les demandes de congé</div>
                        <div class="small text-muted">Traiter les demandes en attente de validation</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/admin/leave-history" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-clock-history"></i></span>
                    <div>
                        <div class="fw-semibold">Consulter tout l'historique</div>
                        <div class="small text-muted">Vue globale de toutes les demandes de l'entreprise</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
    </div>

    <h2 class="h6 text-uppercase text-muted fw-semibold mb-3" style="letter-spacing: 0.04em;">
        Configuration &amp; référentiels
    </h2>
    <div class="row g-3 mb-4">
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/admin/employees" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-person-badge"></i></span>
                    <div>
                        <div class="fw-semibold">Gérer les employés</div>
                        <div class="small text-muted">Comptes utilisateurs, rôles et rattachements</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/admin/departments" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-building"></i></span>
                    <div>
                        <div class="fw-semibold">Gérer les départements</div>
                        <div class="small text-muted">Services, équipes et responsables</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/admin/leave-types" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-tags"></i></span>
                    <div>
                        <div class="fw-semibold">Gérer les types de congé</div>
                        <div class="small text-muted">Congés payés, maladie, sans solde et règles</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/admin/balances" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-wallet2"></i></span>
                    <div>
                        <div class="fw-semibold">Gérer les soldes de congé</div>
                        <div class="small text-muted">Attribution et ajustement des jours disponibles</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
    </div>

    <h2 class="h6 text-uppercase text-muted fw-semibold mb-3" style="letter-spacing: 0.04em;">
        Espace personnel
    </h2>
    <div class="row g-3">
        <div class="col-12 col-md-6">
            <a href="${pageContext.request.contextPath}/employee/leave-requests" class="gc-action-card">
                <div class="d-flex align-items-center gap-3">
                    <span class="gc-icon-box"><i class="bi bi-journal-text"></i></span>
                    <div>
                        <div class="fw-semibold">Mes demandes de congé</div>
                        <div class="small text-muted">Gérer mes propres demandes personnelles</div>
                    </div>
                </div>
                <i class="bi bi-chevron-right text-muted"></i>
            </a>
        </div>
    </div>
</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>