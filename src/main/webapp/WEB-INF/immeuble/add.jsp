<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Ajouter Immeuble</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-6">Ajouter un Immeuble</h1>

    <form action="<%=request.getContextPath()%>/immeuble?action=save" method="post"
          class="bg-white p-6 rounded shadow max-w-lg" enctype="multipart/form-data">

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Nom :</label>
            <input type="text" name="nom" class="w-full border px-3 py-2 rounded" required>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Adresse :</label>
            <input type="text" name="adresse" class="w-full border px-3 py-2 rounded">
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Nombre d'étages :</label>
            <input type="number" name="nombreEtages" class="w-full border px-3 py-2 rounded">
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Ville :</label>
            <input type="text" name="ville" class="w-full border px-3 py-2 rounded">
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Code Postal :</label>
            <input type="text" name="codePostal" class="w-full border px-3 py-2 rounded">
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Description :</label>
            <textarea name="description" class="w-full border px-3 py-2 rounded" rows="4"></textarea>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Équipements :</label>
            <textarea name="equipements" class="w-full border px-3 py-2 rounded" rows="2"></textarea>
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Loyer (€) :</label>
            <input type="number" step="0.01" name="loyer" class="w-full border px-3 py-2 rounded">
        </div>

        <div class="mb-4">
            <label class="block mb-2 font-semibold">Photo :</label>
            <input type="file" name="photo" accept="image/*" class="w-full border px-3 py-2 rounded">
        </div>

        <div class="flex space-x-4">
            <button type="submit" class="bg-green-500 text-white px-4 py-2 rounded hover:bg-green-600">Ajouter</button>
            <a href="<%=request.getContextPath()%>/immeuble?action=list" class="bg-gray-400 text-white px-4 py-2 rounded hover:bg-gray-500">Annuler</a>
        </div>
    </form>
</div>

</body>
</html>
