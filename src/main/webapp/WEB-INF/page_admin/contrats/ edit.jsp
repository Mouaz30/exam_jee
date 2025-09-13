<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Contrat</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<!-- Navbar -->
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Modifier Contrat</h1>

    <form action="${pageContext.request.contextPath}/admin/contrats?action=edit"
          method="post"
          class="bg-white p-6 rounded shadow space-y-4">

        <!-- ID caché -->
        <input type="hidden" name="id" value="${contrat.id}">

        <!-- Sélection Locataire -->
        <div>
            <label for="locataireId" class="block mb-1 font-medium">Locataire</label>
            <select id="locataireId" name="locataireId" required
                    class="border p-2 w-full rounded">
                <c:forEach var="l" items="${locataires}">
                    <option value="${l.id}" <c:if test="${contrat.locataire.id == l.id}">selected</c:if>>
                            ${l.nom}
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Sélection Unité -->
        <div>
            <label for="uniteId" class="block mb-1 font-medium">Unité</label>
            <select id="uniteId" name="uniteId" required
                    class="border p-2 w-full rounded">
                <c:forEach var="u" items="${unites}">
                    <option value="${u.id}" <c:if test="${contrat.unite.id == u.id}">selected</c:if>>
                            ${u.numero}
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Date Début -->
        <div>
            <label for="dateDebut" class="block mb-1 font-medium">Date Début</label>
            <input type="date" id="dateDebut" name="dateDebut"
                   value="${contrat.dateDebut}" required
                   class="border p-2 w-full rounded">
        </div>

        <!-- Date Fin -->
        <div>
            <label for="dateFin" class="block mb-1 font-medium">Date Fin</label>
            <input type="date" id="dateFin" name="dateFin"
                   value="${contrat.dateFin}" required
                   class="border p-2 w-full rounded">
        </div>

        <!-- Boutons -->
        <div class="flex justify-end space-x-2">
            <a href="${pageContext.request.contextPath}/admin/contrats"
               class="bg-gray-400 text-white px-4 py-2 rounded hover:bg-gray-500">
                Annuler
            </a>
            <button type="submit"
                    class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">
                Mettre à jour
            </button>
        </div>
    </form>
</div>

</body>
</html>
