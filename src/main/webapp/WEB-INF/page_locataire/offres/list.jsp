<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble"%>
<%@ page import="java.util.List"%>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Immeuble> offres = (List<Immeuble>) request.getAttribute("offres");
    if (offres == null) offres = new java.util.ArrayList<>();
%>

<div class="container mx-auto px-6 py-10">
    <h1 class="text-2xl font-bold mb-6">Consulter les Offres</h1>

    <!-- Filtres -->
    <form method="get" action="<%= request.getContextPath() %>/offres" class="mb-6 flex flex-wrap gap-4">
        <input type="text" name="ville" placeholder="Ville" class="border px-3 py-2 rounded">
        <input type="number" name="prixMin" placeholder="Loyer min" class="border px-3 py-2 rounded">
        <input type="number" name="prixMax" placeholder="Loyer max" class="border px-3 py-2 rounded">
        <input type="number" name="pieces" placeholder="Nombre de pièces" class="border px-3 py-2 rounded">
        <button type="submit" class="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600 transition-colors">Filtrer</button>
    </form>

    <!-- Cartes offres -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
        <% if (!offres.isEmpty()) {
            for(Immeuble i : offres) { %>
        <div class="bg-white p-6 rounded-xl shadow hover:shadow-lg transition-shadow">
            <img src="<%= i.getPhoto() != null ? i.getPhoto() : 'default.jpg' %>" alt="Image <%= i.getNom() %>" class="w-full h-48 object-cover rounded mb-3">
            <h3 class="text-lg font-semibold text-gray-900 mb-1"><%= i.getNom() %></h3>
            <p class="text-gray-700 mb-1"><strong>Ville :</strong> <%= i.getVille() %></p>
            <p class="text-gray-700 mb-1"><strong>Description :</strong> <%= i.getDescription() %></p>
            <p class="text-green-600 font-bold"><strong>Loyer :</strong> <%= i.getLoyer() %> FCFA/mois</p>
            <p class="text-gray-700 mb-1"><strong>Pièces :</strong> <%= i.getNombrePieces() %></p>
            <a href="<%=request.getContextPath()%>/offres/detail?id=<%=i.getId()%>"
               class="mt-3 inline-block bg-blue-500 text-white py-2 px-4 rounded hover:bg-blue-600 transition-colors">Voir détails</a>
        </div>
        <% } } else { %>
        <p class="text-gray-500 col-span-full">Aucune offre correspondante.</p>
        <% } %>
    </div>
</div>
