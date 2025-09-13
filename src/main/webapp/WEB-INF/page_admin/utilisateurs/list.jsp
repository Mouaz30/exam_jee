<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.gestionimmo.exam_jee.model.Utilisateur" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Utilisateur> utilisateurs = (List<Utilisateur>) request.getAttribute("utilisateurs");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Liste des Utilisateurs</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">
<div class="container mx-auto px-6 py-10 pb-40">

<div class="container mx-auto p-6">
    <div class="flex justify-between items-center mb-6">
        <h1 class="text-2xl font-bold">Liste des Utilisateurs</h1>
        <a href="<%=request.getContextPath()%>/utilisateur?action=add"
           class="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600">Ajouter Utilisateur</a>
    </div>

    <table class="min-w-full bg-white rounded shadow">
        <thead class="bg-gray-200">
        <tr>
            <th class="px-4 py-2">ID</th>
            <th class="px-4 py-2">Nom</th>
            <th class="px-4 py-2">Email</th>
            <th class="px-4 py-2">Rôle</th>
            <th class="px-4 py-2">Actions</th>
        </tr>
        </thead>
        <tbody>
        <% if (utilisateurs != null && !utilisateurs.isEmpty()) {
            for (Utilisateur u : utilisateurs) { %>
        <tr class="border-t">
            <td class="px-4 py-2"><%= u.getId() %></td>
            <td class="px-4 py-2"><%= u.getNom() %></td>
            <td class="px-4 py-2"><%= u.getEmail() %></td>
            <td class="px-4 py-2"><%= u.getRole() %></td>
            <td class="px-4 py-2 space-x-2">
                <a href="<%=request.getContextPath()%>/utilisateur?action=edit&id=<%=u.getId()%>"
                   class="bg-yellow-400 text-white px-3 py-1 rounded hover:bg-yellow-500">Modifier</a>
                <a href="<%=request.getContextPath()%>/utilisateur?action=delete&id=<%=u.getId()%>"
                   class="bg-red-500 text-white px-3 py-1 rounded hover:bg-red-600"
                   onclick="return confirm('Voulez-vous vraiment supprimer cet utilisateur ?');">Supprimer</a>
            </td>
        </tr>
        <%  }
        } else { %>
        <tr>
            <td colspan="5" class="text-center px-4 py-6">Aucun utilisateur disponible.</td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>

</div>

</body>
</html>
