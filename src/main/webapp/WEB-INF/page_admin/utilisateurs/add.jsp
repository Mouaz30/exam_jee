<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-4">Ajouter Utilisateur</h1>

    <form action="<%=request.getContextPath()%>/utilisateur?action=add" method="post" class="space-y-4">
        <input type="text" name="nom" placeholder="Nom" required class="border p-2 w-full">
        <input type="email" name="email" placeholder="Email" required class="border p-2 w-full">
        <input type="password" name="motDePasse" placeholder="Mot de passe" required class="border p-2 w-full">

        <select name="role" class="border p-2 w-full">
            <option value="ADMIN">Admin</option>
            <option value="PROPRIETAIRE">Propriétaire</option>
            <option value="LOCATAIRE">Locataire</option>
        </select>

        <button type="submit" class="bg-green-600 text-white px-4 py-2 rounded hover:bg-green-700">Enregistrer</button>
    </form>
</div>
