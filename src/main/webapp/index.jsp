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
    <div class="gc-card gc-welcome-card text-center">
        <div class="gc-icon-box mx-auto mb-4">
            <i class="bi bi-calendar2-check"></i>
        </div>
        <p class="text-uppercase small fw-bold text-primary mb-3" style="letter-spacing: .12em;">
            Gestion des congés du personnel
        </p>
        <h1 class="display-5 fw-bold mb-3" style="letter-spacing: -.055em;">Du temps pour l'essentiel.</h1>
        <p class="text-muted mx-auto mb-4" style="max-width: 34rem; line-height: 1.75;">
            Une plateforme simple pour déposer vos demandes, suivre leur avancement
            et permettre à votre équipe de planifier sereinement.
        </p>
        <a href="${pageContext.request.contextPath}/login"
           class="btn btn-primary px-4 py-2 d-inline-flex align-items-center justify-content-center gap-2">
            <span>Accéder à mon espace</span>
            <i class="bi bi-arrow-right"></i>
        </a>
        <div class="d-flex flex-wrap justify-content-center gap-3 gap-md-4 mt-5 pt-4 border-top">
            <span class="small text-muted"><i class="bi bi-check-circle text-success me-1"></i>Suivi transparent</span>
            <span class="small text-muted"><i class="bi bi-people text-primary me-1"></i>Gestion d'équipe</span>
            <span class="small text-muted"><i class="bi bi-shield-check text-primary me-1"></i>Espace sécurisé</span>
        </div>
    </div>
    <p class="text-muted small mt-4 mb-0">
        GestConges &mdash; Votre espace professionnel
    </p>
</main>
</body>
</html>