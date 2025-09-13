<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Immeuble> immeubles = (List<Immeuble>) request.getAttribute("immeubles");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter Une Unité</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Ajouter Une Unité</h1>

    <form action="${pageContext.request.contextPath}/admin/unites" method="post"
          class="bg-white p-6 rounded shadow max-w-lg" enctype="multipart/form-data">
        <input type="hidden" name="action" value="save">

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Numéro :</label>
            <input type="text" name="numero" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Nombre de pièces :</label>
            <input type="number" name="nombrePieces" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Superficie (m²) :</label>
            <input type="number" step="0.01" name="superficie" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Loyer (€) :</label>
            <input type="number" step="0.01" name="loyerMensuel" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Disponible :</label>
            <input type="checkbox" name="disponible" checked>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Description :</label>
            <textarea name="description" class="w-full border px-3 py-2 rounded"></textarea>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Immeuble :</label>
            <select name="immeubleId" class="w-full border px-3 py-2 rounded" required>
                <c:forEach var="i" items="${immeubles}">
                    <option value="${i.id}">${i.nom}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Photo :</label>
            <input type="file" name="photo" class="w-full border px-3 py-2 rounded">
        </div>

        <button type="submit" class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">Enregistrer</button>
    </form>
</div>

</body>
</html>
