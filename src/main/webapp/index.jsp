<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.ImmeubleDTO" %>
<%@ page import="java.util.List" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<ImmeubleDTO> immeubles = (List<ImmeubleDTO>) request.getAttribute("immeubles");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - Gestion Immo</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<div class="container mx-auto p-6">
    <h1 class="text-3xl font-bold mb-8 text-center">Offres de location disponibles</h1>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <% if (immeubles != null && !immeubles.isEmpty()) {
            for (ImmeubleDTO i : immeubles) { %>
        <div class="bg-white p-6 rounded-xl shadow hover:shadow-lg transition-shadow flex flex-col justify-between">
            <div>
                <!-- Image si disponible -->
                <% if (i.getPhoto() != null && !i.getPhoto().isEmpty()) { %>
                <img src="<%=request.getContextPath()%>/uploads/<%=i.getPhoto()%>"
                     alt="Photo immeuble"
                     class="w-full h-48 object-cover rounded mb-4" />
                <% } %>

                <h3 class="text-xl font-semibold text-gray-900 mb-2"><%= i.getNom() %></h3>
                <p class="text-gray-700 mb-1"><strong>Ville :</strong> <%= i.getVille() %></p>

                <p class="text-green-600 font-bold mb-2">
                    <strong>Loyer :</strong>
                    <%= i.getLoyerPremiereUnite() != null ? i.getLoyerPremiereUnite() + " FCFA/mois" : "N/A" %>
                </p>

                <p class="text-gray-700 mb-1">
                    <strong>Disponible :</strong>
                    <%= i.getDisponiblePremiereUnite() != null && i.getDisponiblePremiereUnite() ? "Oui" : "Non" %>
                </p>
            </div>

            <a href="<%=request.getContextPath()%>/offres/details?id=<%=i.getId()%>"
               class="mt-3 inline-block bg-green-500 text-white py-2 px-4 rounded hover:bg-green-600 transition-colors text-center">
                Voir détails
            </a>
        </div>
        <%  }
        } else { %>
        <p class="text-gray-700 col-span-3 text-center">Aucune offre disponible pour le moment.</p>
        <% } %>
    </div>
</div>

</body>
</html>
