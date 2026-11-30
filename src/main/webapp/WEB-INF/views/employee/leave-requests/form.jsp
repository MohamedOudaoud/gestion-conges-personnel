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
                    <input type="hidden" name="id" value="${demande.id}">
                </c:if>

                <div class="mb-3">
                    <label class="form-label" for="typeCongeId">Type de congé</label>
                    <select class="form-select" id="typeCongeId"
                            name="typeCongeId" required>
                        <option value="">Choisir un type</option>
                        <c:forEach items="${typesConge}" var="typeConge">
                            <option value="${typeConge.id}"
                                    <c:if test="${formTypeId eq typeConge.id}">selected</c:if>>
                                <c:out value="${typeConge.libelle}"/>
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label" for="dateDebut">Date de début</label>
                        <input class="form-control" id="dateDebut" name="dateDebut"
                               type="date" value="<c:out value='${formDateDebut}'/>"
                               required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label" for="dateFin">Date de fin</label>
                        <input class="form-control" id="dateFin" name="dateFin"
                               type="date" value="<c:out value='${formDateFin}'/>"
                               required>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label" for="motif">Motif</label>
                    <textarea class="form-control" id="motif" name="motif"
                              rows="4" maxlength="1000" required><c:out value="${formMotif}"/></textarea>
                </div>

                <div class="d-flex gap-2">
                    <button class="btn btn-primary" type="submit">Envoyer</button>
                    <a class="btn btn-outline-secondary"
                       href="${pageContext.request.contextPath}/employee/leave-requests">
                        Annuler
                    </a>
                </div>
            </form>
        </div>
    </div>
</main>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
