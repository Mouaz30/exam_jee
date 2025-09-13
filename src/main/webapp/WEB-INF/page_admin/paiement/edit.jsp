<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Paiement</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Modifier Paiement</h1>

    <form action="${pageContext.request.contextPath}/admin/paiements?action=edit" method="post" class="bg-white p-6 rounded shadow space-y-4">
        <input type="hidden" name="id" value="${paiement.id}">

        <!-- Sélection du Contrat -->
        <div>
            <label for="contratId" class="block mb-1 font-medium">Contrat</label>
            <select id="contratId" name="contratId" required class="border p-2 w-full rounded">
                <c:forEach var="c" items="${contrats}">
                    <option value="${c.id}" ${paiement.contrat.id == c.id ? 'selected' : ''}>
                            ${c.unite.numero} - ${c.locataire.nom}
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Montant -->
        <div>
            <label for="montant" class="block mb-1 font-medium">Montant (€)</label>
            <input type="number" step="0.01" id="montant" name="montant" value="${paiement.montant}" required class="border p-2 w-full rounded">
        </div>

        <!-- Mois -->
        <div>
            <label for="mois" class="block mb-1 font-medium">Mois</label>
            <input type="number" id="mois" name="mois" min="1" max="12" value="${paiement.mois}" required class="border p-2 w-full rounded">
        </div>

        <!-- Année -->
        <div>
            <label for="annee" class="block mb-1 font-medium">Année</label>
            <input type="number" id="annee" name="annee" min="2000" max="2100" value="${paiement.annee}" required class="border p-2 w-full rounded">
        </div>

        <!-- Boutons -->
        <div class="flex justify-end space-x-2">
            <a href="${pageContext.request.contextPath}/admin/paiements" class="bg-gray-400 text-white px-4 py-2 rounded hover:bg-gray-500">
                Annuler
            </a>
            <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700">
                Mettre à jour
            </button>
        </div>

    </form>
</div>

</body>
</html>
