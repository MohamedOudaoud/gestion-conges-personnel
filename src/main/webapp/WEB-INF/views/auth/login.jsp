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
<body class="gc-auth-page">

<main class="container-fluid p-0 gc-auth-shell">
    <div class="row g-0 min-vh-100">
        <section class="col-lg-7 gc-auth-aside">
            <a class="gc-auth-brand text-decoration-none"
               href="${pageContext.request.contextPath}/">
                <span class="gc-icon-box"><i class="bi bi-calendar2-check"></i></span>
                <span>GestConges</span>
            </a>
            <div class="gc-auth-message">
                <p class="text-uppercase small fw-semibold mb-3" style="letter-spacing: .14em; color: #b7c8ff;">
                    Votre espace professionnel
                </p>
                <h1>Le temps libre, mieux organisé.</h1>
                <p class="mt-4 mb-4">
                    Gérez vos congés en toute simplicité. Retrouvez vos demandes, vos validations
                    et votre historique au même endroit.
                </p>
                <div class="gc-auth-benefit">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Un suivi clair de chaque demande</span>
                </div>
                <div class="gc-auth-benefit">
                    <i class="bi bi-check-circle-fill"></i>
                    <span>Une gestion adaptée à votre équipe</span>
                </div>
            </div>
            <div class="gc-auth-aside-note">GestConges &mdash; Gestion des congés du personnel</div>
        </section>

        <section class="col-lg-5 gc-auth-content">
            <div class="gc-auth-card">
                <div class="mb-4">
                    <div class="gc-icon-box mb-4"><i class="bi bi-person-lock"></i></div>
                    <p class="text-uppercase small fw-bold text-primary mb-2" style="letter-spacing: .1em;">
                        Connexion sécurisée
                    </p>
                    <h2 class="h3 fw-bold mb-2" style="letter-spacing: -.04em;">Ravi de vous revoir</h2>
                    <p class="text-muted mb-0">Connectez-vous pour accéder à votre espace personnel.</p>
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
                        <label for="email" class="form-label small fw-semibold">Adresse email</label>
                        <input type="email"
                               class="form-control"
                               id="email"
                               name="email"
                               placeholder="nom@entreprise.com"
                               autocomplete="username"
                               required
                               autofocus>
                    </div>

                    <div class="mb-4">
                        <label for="password" class="form-label small fw-semibold">Mot de passe</label>
                        <input type="password"
                               class="form-control"
                               id="password"
                               name="password"
                               placeholder="Votre mot de passe"
                               autocomplete="current-password"
                               required>
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-2">
                        <span>Se connecter</span>
                        <i class="bi bi-arrow-right ms-1"></i>
                    </button>
                </form>

                <div class="border-top mt-4 pt-3 text-center">
                    <a href="${pageContext.request.contextPath}/"
                       class="text-muted text-decoration-none small d-inline-flex align-items-center gap-2">
                        <i class="bi bi-arrow-left"></i>
                        <span>Retour à l'accueil</span>
                    </a>
                </div>
            </div>
        </section>
    </div>
</main>

</body>
</html>