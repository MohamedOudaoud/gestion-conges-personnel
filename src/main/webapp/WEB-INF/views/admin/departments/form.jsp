<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="${formTitle}"/>
</jsp:include>
<main class="container py-4">
    <div class="row justify-content-center">
        <div class="col-lg-7">
            <h1 class="h2 mb-4"><c:out value="${formTitle}"/></h1>

            <c:if test="${not empty error}">
                <div class="alert alert-danger" role="alert">
                    <c:out value="${error}"/>
                </div>
            </c:if>

            <form action="${formAction}" method="post" class="card card-body shadow-sm">
                <c:if test="${isEdit}">
                    <input type="hidden" name="id" value="${departement.id}">
                </c:if>

                <div class="mb-3">
                    <label class="form-label" for="nom">Nom</label>
                    <input class="form-control" id="nom" name="nom"
                           value="<c:out value='${not empty param.nom ? param.nom : departement.nom}'/>"
                           maxlength="255" required>
                </div>

                <div class="mb-4">
                    <label class="form-label" for="description">Description</label>
                    <textarea class="form-control" id="description"
                              name="description" rows="4" maxlength="255"><c:out value="${not empty param.description ? param.description : departement.description}"/></textarea>
                </div>

                <div class="d-flex gap-2">
                    <button class="btn btn-primary" type="submit">Enregistrer</button>
                    <a class="btn btn-outline-secondary"
                       href="${pageContext.request.contextPath}/admin/departments">
                        Annuler
                    </a>
                </div>
            </form>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
