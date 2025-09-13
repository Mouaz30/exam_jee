<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Paiements</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<!-- Inclusion du template de navigation -->
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<div class="container mx-auto p-6">
    <div class="flex justify-between items-center mb-6">
        <h1 class="text-2xl font-bold">Liste des Paiements</h1>
        <a href="${pageContext.request.contextPath}/admin/paiements?action=add"
           class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">
            Ajouter Paiement
        </a>
    </div>

    <div class="overflow-x-auto">
        <table class="min-w-full bg-white rounded shadow">
            <thead class="bg-gray-200">
            <tr>
                <th class="px-4 py-2">ID</th>
                <th class="px-4 py-2">Contrat</th>
                <th class="px-4 py-2">Montant</th>
                <th class="px-4 py-2">Mois</th>
                <th class="px-4 py-2">Année</th>
                <th class="px-4 py-2">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${not empty paiements}">
                    <c:forEach var="p" items="${paiements}">
                        <tr class="border-t hover:bg-gray-50">
                            <td class="px-4 py-2">${p.id}</td>
                            <td class="px-4 py-2">
                                    ${p.contrat.unite.numero} - ${p.contrat.locataire.nom}
                            </td>
                            <td class="px-4 py-2">${p.montant} €</td>
                            <td class="px-4 py-2">${p.mois}</td>
                            <td class="px-4 py-2">${p.annee}</td>
                            <td class="px-4 py-2 space-x-2">
                                <a href="${pageContext.request.contextPath}/admin/paiements?action=edit&id=${p.id}"
                                   class="bg-yellow-400 text-white px-3 py-1 rounded hover:bg-yellow-500">
                                    Modifier
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/paiements?action=delete&id=${p.id}"
                                   class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600"
                                   onclick="return confirm('Voulez-vous vraiment supprimer ce paiement ?');">
                                    Supprimer
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="6" class="text-center px-4 py-6">
                            Aucun paiement disponible.
                        </td>
                    </tr>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
