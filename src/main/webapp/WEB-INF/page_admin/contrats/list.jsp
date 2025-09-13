<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Contrats</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<div class="container mx-auto p-6">
    <div class="flex flex-col md:flex-row justify-between items-center mb-6">
        <h1 class="text-2xl font-bold mb-4 md:mb-0">Liste des Contrats</h1>
        <a href="${pageContext.request.contextPath}/admin/contrats?action=add"
           class="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600">
            Ajouter Contrat
        </a>
    </div>

    <div class="overflow-x-auto">
        <table class="min-w-full bg-white rounded shadow">
            <thead class="bg-gray-200">
            <tr>
                <th class="px-4 py-2">ID</th>
                <th class="px-4 py-2">Locataire</th>
                <th class="px-4 py-2">Unité</th>
                <th class="px-4 py-2">Date Début</th>
                <th class="px-4 py-2">Date Fin</th>
                <th class="px-4 py-2">Loyer Mensuel</th>
                <th class="px-4 py-2">Actions</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${not empty contrats}">
                    <c:forEach var="contrat" items="${contrats}">
                        <tr class="border-t hover:bg-gray-50">
                            <td class="px-4 py-2">${contrat.id}</td>
                            <td class="px-4 py-2">
                                <c:choose>
                                    <c:when test="${contrat.locataire != null}">${contrat.locataire.nom}</c:when>
                                    <c:otherwise>--</c:otherwise>
                                </c:choose>
                            </td>
                            <td class="px-4 py-2">
                                <c:choose>
                                    <c:when test="${contrat.unite != null}">${contrat.unite.numero}</c:when>
                                    <c:otherwise>--</c:otherwise>
                                </c:choose>
                            </td>
                            <td class="px-4 py-2">${contrat.dateDebut}</td>
                            <td class="px-4 py-2">${contrat.dateFin}</td>
                            <td class="px-4 py-2">${contrat.loyerMensuel} €</td>
                            <td class="px-4 py-2 space-x-2">
                                <a href="${pageContext.request.contextPath}/admin/contrats?action=edit&id=${contrat.id}"
                                   class="bg-yellow-400 text-white px-3 py-1 rounded hover:bg-yellow-500">
                                    Modifier
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/contrats?action=delete&id=${contrat.id}"
                                   class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600"
                                   onclick="return confirm('Voulez-vous vraiment supprimer ce contrat ?');">
                                    Supprimer
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="7" class="text-center px-4 py-6">
                            Aucun contrat disponible.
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
