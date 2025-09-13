<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble"%>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    Immeuble immeuble = (Immeuble) request.getAttribute("immeuble");
    if (immeuble == null) {
        response.sendRedirect(request.getContextPath() + "/offres");
        return;
    }
%>

<div class="container mx-auto px-6 py-10">
    <div class="bg-white p-6 rounded-xl shadow">
        <h1 class="text-3xl font-bold mb-4"><%= immeuble.getNom() %></h1>
        <img src="<%= immeuble.getPhoto() != null ? immeuble.getPhoto() : "default.jpg" %>"
             alt="Image <%= immeuble.getNom() %>" class="w-full h-64 object-cover rounded mb-4">

        <p class="text-gray-700 mb-2"><strong>Ville :</strong> <%= immeuble.getVille() %></p>
        <p class="text-gray-700 mb-2"><strong>Adresse :</strong> <%= immeuble.getAdresse() %></p>
        <p class="text-gray-700 mb-2"><strong>Description :</strong> <%= immeuble.getDescription() %></p>
        <p class="text-gray-700 mb-2"><strong>Équipements :</strong> <%= immeuble.getEquipements() %></p>
        <p class="text-green-600 font-bold mb-2"><strong>Loyer :</strong> <%= immeuble.getLoyer() %> FCFA/mois</p>
        <p class="text-gray-700 mb-4"><strong>Nombre de pièces :</strong> <%= immeuble.getNombrePieces() %></p>

        <form action="<%= request.getContextPath() %>/locataire/demande" method="post">
            <input type="hidden" name="immeubleId" value="<%= immeuble.getId() %>">
            <button type="submit" class="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600 transition-colors">
                Envoyer demande de location
            </button>
        </form>
    </div>
</div>
