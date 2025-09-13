<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Unités</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<div class="container mx-auto p-6">
    <div class="flex justify-between items-center mb-6">
        <h1 class="text-2xl font-bold">Liste des Unités</h1>
        <a href="${pageContext.request.contextPath}/admin/unites?action=add"
           class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">Ajouter Unité</a>
    </div>

    <table class="min-w-full bg-white rounded shadow">
        <thead class="bg-gray-200">
        <tr>
            <th class="px-4 py-2 border">ID</th>
            <th class="px-4 py-2 border">Photo</th>
            <th class="px-4 py-2 border">Numéro</th>
            <th class="px-4 py-2 border">Nombre de pièces</th>
            <th class="px-4 py-2 border">Superficie</th>
            <th class="px-4 py-2 border">Loyer</th>
            <th class="px-4 py-2 border">État</th>
            <th class="px-4 py-2 border">Immeuble</th>
            <th class="px-4 py-2 border">Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="u" items="${unites}">
            <tr class="border-t">
                <td class="px-4 py-2 border">${u.id}</td>
                <td class="px-4 py-2 border">
                    <c:choose>
                        <c:when test="${not empty u.photo}">
                            <img src="${pageContext.request.contextPath}${u.photo}" alt="Photo Unité"
                                 class="w-16 h-16 object-cover rounded">
                        </c:when>
                        <c:otherwise>Aucune</c:otherwise>
                    </c:choose>
                </td>
                <td class="px-4 py-2 border">${u.numero}</td>
                <td class="px-4 py-2 border">${u.nombrePieces}</td>
                <td class="px-4 py-2 border">${u.superficie} m²</td>
                <td class="px-4 py-2 border">${u.loyerMensuel} €</td>
                <td class="px-4 py-2 border">
                    <c:choose>
                        <c:when test="${u.disponible}">Disponible</c:when>
                        <c:otherwise>Loué</c:otherwise>
                    </c:choose>
                </td>
                <td class="px-4 py-2 border">${u.immeuble.nom}</td>
                <td class="px-4 py-2 border space-x-2">
                    <a href="${pageContext.request.contextPath}/admin/unites?action=edit&id=${u.id}"
                       class="bg-yellow-400 text-white px-3 py-1 rounded hover:bg-yellow-500">Modifier</a>
                    <a href="${pageContext.request.contextPath}/admin/unites?action=delete&id=${u.id}"
                       class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600"
                       onclick="return confirm('Supprimer cette unité ?');">Supprimer</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty unites}">
            <tr>
                <td colspan="9" class="text-center px-4 py-6">Aucune unité disponible.</td>
            </tr>
        </c:if>
        </tbody>
    </table>
</div>

</body>
</html>
