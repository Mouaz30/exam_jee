<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Immeuble> immeubles = (List<Immeuble>) request.getAttribute("immeubles");
    com.gestionimmo.exam_jee.model.UniteLocation unite = (com.gestionimmo.exam_jee.model.UniteLocation) request.getAttribute("unite");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Modifier Une Unité</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Modifier Une Unité</h1>

    <form action="${pageContext.request.contextPath}/admin/unites" method="post"
          class="bg-white p-6 rounded shadow max-w-lg" enctype="multipart/form-data">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="${unite.id}">

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Numéro :</label>
            <input type="text" name="numero" value="${unite.numero}" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Nombre de pièces :</label>
            <input type="number" name="nombrePieces" value="${unite.nombrePieces}" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Superficie (m²) :</label>
            <input type="number" step="0.01" name="superficie" value="${unite.superficie}" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Loyer (€) :</label>
            <input type="number" step="0.01" name="loyerMensuel" value="${unite.loyerMensuel}" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Disponible :</label>
            <input type="checkbox" name="disponible" <c:if test="${unite.disponible}">checked</c:if>>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Description :</label>
            <textarea name="description" class="w-full border px-3 py-2 rounded">${unite.description}</textarea>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Immeuble :</label>
            <select name="immeubleId" class="w-full border px-3 py-2 rounded" required>
                <c:forEach var="i" items="${immeubles}">
                    <option value="${i.id}" <c:if test="${unite.immeuble.id == i.id}">selected</c:if>>${i.nom}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Photo :</label>
            <c:if test="${unite.photo != null}">
                <img src="${pageContext.request.contextPath}${unite.photo}" alt="Photo de l'unité" class="w-32 h-32 object-cover mb-2 rounded">
            </c:if>
            <input type="file" name="photo" class="w-full border px-3 py-2 rounded">
        </div>

        <button type="submit" class="bg-yellow-500 text-white px-4 py-2 rounded hover:bg-yellow-600">Mettre à jour</button>
    </form>
</div>

</body>
</html>
