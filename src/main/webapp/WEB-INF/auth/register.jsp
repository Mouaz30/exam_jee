<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-green-100 flex items-center justify-center h-screen">
<div class="bg-white p-10 rounded shadow-lg w-96">
    <h1 class="text-2xl font-bold mb-5 text-center text-green-600">Inscription</h1>
    <form action="${pageContext.request.contextPath}/auth" method="post">
        <input type="hidden" name="action" value="register">
        <div class="mb-4">
            <label class="block text-gray-700">Nom</label>
            <input type="text" name="nom" required
                   class="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-green-400">
        </div>
        <div class="mb-4">
            <label class="block text-gray-700">Email</label>
            <input type="email" name="email" required
                   class="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-green-400">
        </div>
        <div class="mb-4">
            <label class="block text-gray-700">Mot de passe</label>
            <input type="password" name="motDePasse" required
                   class="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-green-400">
        </div>
        <div class="mb-4">
            <label class="block text-gray-700">Rôle</label>
            <select name="role" required class="w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-green-400">
                <option value="LOCATAIRE">Locataire</option>
                <option value="PROPRIETAIRE">Propriétaire</option>
                <option value="ADMIN">Admin</option>
            </select>
        </div>
        <c:if test="${not empty error}">
            <p class="text-red-500 mb-3">${error}</p>
        </c:if>
        <button type="submit"
                class="w-full bg-green-500 text-white py-2 rounded hover:bg-green-600 transition">S’inscrire
        </button>
    </form>
    <p class="text-center mt-4 text-gray-600">
        Déjà un compte? <a href="${pageContext.request.contextPath}/auth?action=login" class="text-green-500">Se connecter</a>
    </p>
</div>
</body>
</html>
