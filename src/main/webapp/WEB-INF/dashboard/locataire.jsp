<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%@ page import="com.gestionimmo.exam_jee.model.Utilisateur" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<%@ page import="java.util.List" %>

<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    Utilisateur user = (Utilisateur) session.getAttribute("user");
    if (user == null || user.getRole() != Utilisateur.Role.LOCATAIRE) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }

    List<Immeuble> offres = (List<Immeuble>) request.getAttribute("offres");
    int totalUnitesLoue = (Integer) request.getAttribute("totalUnitesLoue");
    int contratsActifs = (Integer) request.getAttribute("contratsActifs");
    int paiementsEnAttente = (Integer) request.getAttribute("paiementsEnAttente");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Locataire</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen font-sans">

<div class="container mx-auto px-6 py-10">
    <h1 class="text-3xl font-bold mb-8">Bienvenue, <%= user.getNom() %></h1>

    <!-- Statistiques principales -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6 mb-10">
        <div class="bg-white p-6 rounded-xl shadow text-center">
            <h2 class="font-semibold text-lg mb-2">Contrats actifs</h2>
            <p class="text-3xl font-bold text-green-600"><%= contratsActifs %></p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow text-center">
            <h2 class="font-semibold text-lg mb-2">Unités louées</h2>
            <p class="text-3xl font-bold text-blue-600"><%= totalUnitesLoue %></p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow text-center">
            <h2 class="font-semibold text-lg mb-2">Paiements en attente</h2>
            <p class="text-3xl font-bold text-red-600"><%= paiementsEnAttente %></p>
        </div>
    </div>

    <!-- Offres disponibles -->
    <h2 class="text-2xl font-bold mb-4">Offres disponibles</h2>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <% if (offres != null && !offres.isEmpty()) {
            for (Immeuble i : offres) { %>
        <div class="bg-white p-6 rounded-xl shadow hover:shadow-lg transition-shadow">
            <h3 class="text-lg font-semibold text-gray-900 mb-2"><%= i.getNom() %></h3>
            <p class="text-gray-700 mb-1"><strong>Ville :</strong> <%= i.getVille() %></p>
            <p class="text-gray-700 mb-1"><strong>Description :</strong> <%= i.getDescription() %></p>
            <p class="text-green-600 font-bold"><strong>Loyer :</strong>
                <%= (i.getUnites() != null && !i.getUnites().isEmpty()) ? i.getUnites().get(0).getLoyer() : "N/A" %> FCFA/mois
            </p>
            <a href="<%=request.getContextPath()%>/offres/details?id=<%=i.getId()%>"
               class="mt-3 inline-block bg-green-500 text-white py-2 px-4 rounded hover:bg-green-600 transition-colors">
                Voir détails
            </a>
        </div>
        <% } } else { %>
        <p class="text-gray-700 col-span-3 text-center">Aucune offre disponible.</p>
        <% } %>
    </div>
</div>

</body>
</html>
