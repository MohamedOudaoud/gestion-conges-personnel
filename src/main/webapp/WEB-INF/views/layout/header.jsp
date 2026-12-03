<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${param.title}"/> - GestConges</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/app.css"
          rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg gc-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center gap-2"
           href="${pageContext.request.contextPath}/dashboard">
            <span class="gc-icon-box"><i class="bi bi-calendar2-check"></i></span>
            <span>GestConges</span>
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse"
                data-bs-target="#mainNavigation" aria-controls="mainNavigation"
                aria-expanded="false" aria-label="Afficher le menu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNavigation">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 ms-lg-3 gap-1">
                <li class="nav-item">
                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/dashboard">Tableau de bord</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/employee/leave-requests">Mes demandes</a>
                </li>
                <c:choose>
                    <c:when test="${sessionScope.employeRole eq 'RESPONSABLE'}">
                        <li class="nav-item">
                            <a class="nav-link"
                               href="${pageContext.request.contextPath}/manager/leave-requests">Validations</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link"
                               href="${pageContext.request.contextPath}/manager/leave-history">Historique équipe</a>
                        </li>
                    </c:when>
                    <c:when test="${sessionScope.employeRole eq 'ADMIN'}">
                        <li class="nav-item">
                            <a class="nav-link"
                               href="${pageContext.request.contextPath}/admin/leave-requests">Validations</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link"
                               href="${pageContext.request.contextPath}/admin/leave-history">Historique global</a>
                        </li>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button"
                               data-bs-toggle="dropdown" aria-expanded="false">Administration</a>
                            <ul class="dropdown-menu shadow-sm border-light-subtle">
                                <li><a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/admin/employees">Employés</a></li>
                                <li><a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/admin/departments">Départements</a></li>
                                <li><a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/admin/leave-types">Types de congé</a></li>
                                <li><a class="dropdown-item"
                                       href="${pageContext.request.contextPath}/admin/balances">Soldes de congé</a></li>
                            </ul>
                        </li>
                    </c:when>
                </c:choose>
                <c:if test="${sessionScope.employeRole eq 'EMPLOYE'}">
                    <li class="nav-item">
                        <a class="nav-link"
                           href="${pageContext.request.contextPath}/employee/leave-history">Mon historique</a>
                    </li>
                </c:if>
            </ul>
            <div class="d-flex align-items-lg-center gap-3 pt-2 pt-lg-0 border-top border-lg-0">
                <div class="d-flex align-items-center gap-2">
                    <span class="small fw-medium text-dark">
                        <c:out value="${sessionScope.employePrenom}"/>
                        <c:out value="${sessionScope.employeNom}"/>
                    </span>
                    <c:if test="${not empty sessionScope.employeRole}">
                        <span class="gc-role-badge">
                            <c:out value="${sessionScope.employeRole}"/>
                        </span>
                    </c:if>
                </div>
                <form action="${pageContext.request.contextPath}/logout" method="post">
                    <button class="btn btn-outline-secondary btn-sm d-inline-flex align-items-center gap-1"
                            type="submit">
                        <i class="bi bi-box-arrow-right"></i>
                        <span>Déconnexion</span>
                    </button>
                </form>
            </div>
        </div>
    </div>
</nav>