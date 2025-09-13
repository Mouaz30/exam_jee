<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%@ page import="com.gestionimmo.exam_jee.model.Immeuble"%>--%>
<%--<%@ page import="java.util.List"%>--%>
<%--<%--%>
<%--  List<Immeuble> offres = (List<Immeuble>) request.getAttribute("offres");--%>
<%--  if (offres == null) {--%>
<%--    offres = new java.util.ArrayList<>(); // éviter les nulls--%>
<%--  }--%>
<%--%>--%>

<%--<div class="mt-10">--%>
<%--  <h2 class="text-2xl font-bold mb-6 text-gray-800">Offres de location disponibles</h2>--%>
<%--  <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">--%>

<%--    <% for(Immeuble i : offres) { %>--%>
<%--    <div class="bg-white rounded-xl shadow hover:shadow-lg transition-shadow overflow-hidden">--%>
<%--      <!-- Image de l'immeuble -->--%>
<%--      <div class="h-48 w-full overflow-hidden">--%>
<%--        <img src="<%= i.getPhoto() != null ? i.getPhoto() : request.getContextPath() + "/assets/default-immeuble.jpg" %>"--%>
<%--             alt="<%= i.getNom() %>"--%>
<%--             class="w-full h-full object-cover hover:scale-105 transition-transform duration-300">--%>
<%--      </div>--%>

<%--      <!-- Contenu de la carte -->--%>
<%--      <div class="p-6">--%>
<%--        <h3 class="text-lg font-semibold text-gray-900 mb-2"><%= i.getNom() %></h3>--%>
<%--        <p class="text-gray-700 mb-1"><strong>Ville :</strong> <%= i.getVille() %></p>--%>
<%--        <p class="text-gray-700 mb-2"><strong>Description :</strong> <%= i.getDescription() %></p>--%>
<%--        <p class="text-green-600 font-bold mb-4"><strong>Loyer :</strong>--%>
<%--          <%= (i.getUnites() != null && !i.getUnites().isEmpty()) ? i.getUnites().get(0).getLoyer() : "N/A" %> FCFA/mois--%>
<%--        </p>--%>
<%--        <a href="<%= request.getContextPath() %>/offres/details?id=<%= i.getId() %>"--%>
<%--           class="inline-block bg-blue-500 text-white py-2 px-4 rounded hover:bg-blue-600 transition-colors">--%>
<%--          Voir détails--%>
<%--        </a>--%>
<%--      </div>--%>
<%--    </div>--%>
<%--    <% } %>--%>

<%--    <% if(offres.isEmpty()) { %>--%>
<%--    <p class="text-gray-500 col-span-full text-center">Aucune offre disponible pour le moment.</p>--%>
<%--    <% } %>--%>

<%--  </div>--%>
<%--</div>--%>
