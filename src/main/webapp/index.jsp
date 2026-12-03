<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${not empty sessionScope.employeRole}">
    <c:redirect url="/dashboard"/>
</c:if>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bienvenue - GestConges</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/app.css"
          rel="stylesheet">
</head>
<body>
<main class="container d-flex flex-column justify-content-center align-items-center min-vh-100 py-5">
    <div class="gc-card p-4 p-md-5 text-center" style="width: 100%; max-width: 440px;">
        <div class="gc-icon-box mx-auto mb-3" style="width: 3rem; height: 3rem; font-size: 1.4rem;">
            <i class="bi bi-calendar2-check"></i>
        </div>
        <h1 class="h3 fw-bold mb-2" style="letter-spacing: -0.02em;">GestConges</h1>
        <p class="text-muted small mb-4">
            Plateforme interne de gestion, suivi et validation des demandes de congé du personnel.
        </p>
        <a href="${pageContext.request.contextPath}/login"
           class="btn btn-primary w-100 py-2 fw-medium d-inline-flex align-items-center justify-content-center gap-2">
            <span>Accéder à mon espace</span>
            <i class="bi bi-arrow-right"></i>
        </a>
    </div>
    <p class="text-muted small mt-4 mb-0">
        GestConges &mdash; Espace interne
    </p>
</main>
</body>
</html>