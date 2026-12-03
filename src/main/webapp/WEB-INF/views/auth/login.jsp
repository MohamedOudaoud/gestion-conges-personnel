<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - GestConges</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/app.css"
          rel="stylesheet">
</head>
<body>

<main class="container d-flex flex-column justify-content-center align-items-center min-vh-100 py-5">

    <div class="gc-card p-4 p-md-5" style="width: 100%; max-width: 420px;">

        <div class="text-center mb-4">
            <div class="gc-icon-box mx-auto mb-3" style="width: 2.75rem; height: 2.75rem; font-size: 1.3rem;">
                <i class="bi bi-calendar2-check"></i>
            </div>
            <h1 class="h4 fw-bold mb-1" style="letter-spacing: -0.02em;">GestConges</h1>
            <p class="text-muted small mb-0">
                Connectez-vous à votre espace personnel
            </p>
        </div>

        <c:if test="${param.logout eq 'success'}">
            <div class="alert alert-success py-2 small" role="status">
                Vous avez été déconnecté avec succès.
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 small" role="alert">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="POST">

            <div class="mb-3">
                <label for="email" class="form-label small fw-medium">Adresse email</label>
                <input type="email"
                       class="form-control"
                       id="email"
                       name="email"
                       placeholder="nom@entreprise.com"
                       required
                       autofocus>
            </div>

            <div class="mb-4">
                <label for="password" class="form-label small fw-medium">Mot de passe</label>
                <input type="password"
                       class="form-control"
                       id="password"
                       name="password"
                       placeholder="••••••••"
                       required>
            </div>

            <button type="submit" class="btn btn-primary w-100 py-2 fw-medium">
                Se connecter
            </button>

        </form>

    </div>

    <a href="${pageContext.request.contextPath}/"
       class="text-muted text-decoration-none small mt-4 d-inline-flex align-items-center gap-1">
        <i class="bi bi-arrow-left"></i>
        <span>Retour à l'accueil</span>
    </a>

</main>

</body>
</html>