<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter Contrat</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Ajouter Contrat</h1>

    <form action="${pageContext.request.contextPath}/admin/contrats?action=add"
          method="post"
          class="bg-white p-6 rounded shadow space-y-4">

        <!-- Locataire -->
        <div>
            <label for="locataireId" class="block mb-1 font-medium">Locataire</label>
            <select id="locataireId" name="locataireId" required class="border p-2 w-full rounded">
                <c:forEach var="l" items="${locataires}">
                    <option value="${l.id}">${l.nom}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Unité -->
        <div>
            <label for="uniteId" class="block mb-1 font-medium">Unité</label>
            <select id="uniteId" name="uniteId" required class="border p-2 w-full rounded">
                <c:forEach var="u" items="${unites}">
                    <option value="${u.id}" data-loyer="${u.loyerMensuel}">${u.numero}</option>
                </c:forEach>
            </select>
        </div>

        <!-- Hidden loyerMensuel -->
        <input type="hidden" name="loyerMensuel" id="loyerMensuel" value="0.0">

        <!-- Dates -->
        <div>
            <label for="dateDebut" class="block mb-1 font-medium">Date Début</label>
            <input type="date" id="dateDebut" name="dateDebut" required class="border p-2 w-full rounded">
        </div>

        <div>
            <label for="dateFin" class="block mb-1 font-medium">Date Fin</label>
            <input type="date" id="dateFin" name="dateFin" required class="border p-2 w-full rounded">
        </div>

        <!-- Boutons -->
        <div class="flex justify-end space-x-2">
            <a href="${pageContext.request.contextPath}/admin/contrats" class="bg-gray-400 text-white px-4 py-2 rounded hover:bg-gray-500">
                Annuler
            </a>
            <button type="submit" class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">
                Enregistrer
            </button>
        </div>
    </form>
</div>

<script>
    // Mettre à jour automatiquement le loyer du contrat selon l'unité sélectionnée
    const selectUnite = document.getElementById('uniteId');
    const loyerInput = document.getElementById('loyerMensuel');

    selectUnite.addEventListener('change', function() {
        const selectedOption = selectUnite.options[selectUnite.selectedIndex];
        loyerInput.value = selectedOption.dataset.loyer || 0.0;
    });

    // Initialisation au chargement
    if (selectUnite.options.length > 0) {
        loyerInput.value = selectUnite.options[selectUnite.selectedIndex].dataset.loyer || 0.0;
    }
</script>

</body>
</html>
