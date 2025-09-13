<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<%@ page import="java.util.List" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Immeuble> offres = (List<Immeuble>) request.getAttribute("offres");
    if (offres == null) offres = new java.util.ArrayList<>();
%>

<div class="container mx-auto px-6 py-10 pb-44">
    <h1 class="text-3xl font-bold mb-6">Consulter les Offres</h1>

    <!-- Filtres -->
    <form method="get" action="${pageContext.request.contextPath}/offres" class="flex flex-wrap gap-4 mb-6">
        <input type="text" name="ville" placeholder="Ville"
               class="border rounded px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500">
        <input type="number" name="minPrix" placeholder="Prix min"
               class="border rounded px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500">
        <input type="number" name="maxPrix" placeholder="Prix max"
               class="border rounded px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500">
        <input type="number" name="nbPieces" placeholder="Nombre de pièces"
               class="border rounded px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500">
        <button type="submit"
                class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">Filtrer</button>
    </form>

    <!-- Offres -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <% for(Immeuble i : offres) { %>
        <div class="bg-white rounded-xl shadow hover:shadow-lg transition p-6">
            <img src="<%= i.getPhoto() != null ? i.getPhoto() : "https://via.placeholder.com/400x250" %>"
                 alt="<%= i.getNom() %>" class="w-full h-48 object-cover rounded mb-4">
            <h3 class="text-lg font-semibold mb-2"><%= i.getNom() %></h3>
            <p class="text-gray-700 mb-1"><strong>Ville:</strong> <%= i.getVille() %></p>
            <p class="text-gray-700 mb-1"><strong>Description:</strong> <%= i.getDescription() %></p>
            <p class="text-green-600 font-bold mb-2"><strong>Loyer:</strong> <%= i.getLoyer() %> FCFA/mois</p>
            <a href="${pageContext.request.contextPath}/locataire/locations/detail?id=<%= i.getId() %>"
               class="inline-block bg-blue-500 text-white py-2 px-4 rounded hover:bg-blue-600 transition-colors">Voir détails</a>
        </div>
        <% } %>
        <% if(offres.isEmpty()) { %>
        <p class="text-gray-500 col-span-full">Aucune offre disponible pour le moment.</p>
        <% } %>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
