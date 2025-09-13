<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Immeuble> immeubles = (List<Immeuble>) request.getAttribute("immeubles");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Immeubles</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<div class="container mx-auto p-6">
    <div class="flex justify-between items-center mb-6">
        <h1 class="text-2xl font-bold">Liste des Immeubles</h1>
        <a href="<%=request.getContextPath()%>/immeuble?action=add"
           class="bg-green-500 text-white px-4 py-2 rounded hover:bg-green-600">Ajouter Immeuble</a>
    </div>

    <table class="min-w-full bg-white rounded shadow">
        <thead class="bg-gray-200">
        <tr>
            <th class="px-4 py-2">ID</th>
            <th class="px-4 py-2">Photo</th>
            <th class="px-4 py-2">Nom</th>
            <th class="px-4 py-2">Adresse</th>
            <th class="px-4 py-2">Nombre d'étages</th>
            <th class="px-4 py-2">Ville</th>
            <th class="px-4 py-2">Code Postal</th>
            <th class="px-4 py-2">Description</th>
            <th class="px-4 py-2">Équipements</th>
            <th class="px-4 py-2">Loyer (€)</th>
            <th class="px-4 py-2">Actions</th>
        </tr>
        </thead>
        <tbody>
        <% if (immeubles != null && !immeubles.isEmpty()) {
            for (Immeuble i : immeubles) { %>
        <tr class="border-t">
            <td class="px-4 py-2"><%= i.getId() %></td>
            <td class="px-4 py-2">
                <% if (i.getPhoto() != null && !i.getPhoto().isEmpty()) { %>
                <img src="<%=request.getContextPath()%><%=i.getPhoto()%>" alt="Photo Immeuble"
                     class="w-16 h-16 object-cover rounded">
                <% } else { %>
                <span>Aucune</span>
                <% } %>
            </td>
            <td class="px-4 py-2"><%= i.getNom() %></td>
            <td class="px-4 py-2"><%= i.getAdresse() %></td>
            <td class="px-4 py-2"><%= i.getNombreEtages() != null ? i.getNombreEtages() : "-" %></td>
            <td class="px-4 py-2"><%= i.getVille() %></td>
            <td class="px-4 py-2"><%= i.getCodePostal() %></td>
            <td class="px-4 py-2"><%= i.getDescription() != null ? i.getDescription() : "-" %></td>
            <td class="px-4 py-2"><%= i.getEquipements() != null ? i.getEquipements() : "-" %></td>
            <td class="px-4 py-2"><%= i.getLoyer() %></td>
            <td class="px-4 py-2 space-x-2">
                <a href="<%=request.getContextPath()%>/immeuble?action=edit&id=<%=i.getId()%>"
                   class="bg-yellow-400 text-white px-3 py-1 rounded hover:bg-yellow-500">Modifier</a>
                <a href="<%=request.getContextPath()%>/immeuble?action=delete&id=<%=i.getId()%>"
                   class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600"
                   onclick="return confirm('Voulez-vous vraiment supprimer cet immeuble ?');">Supprimer</a>
            </td>
        </tr>
        <%  }
        } else { %>
        <tr>
            <td colspan="11" class="text-center px-4 py-6">Aucun immeuble disponible.</td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>

</body>
</html>
