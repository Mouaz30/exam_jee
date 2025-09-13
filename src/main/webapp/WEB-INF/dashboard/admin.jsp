<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%@ page import="com.gestionimmo.exam_jee.model.Utilisateur" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<%@ page import="java.util.List" %>
<%
    Utilisateur user = (Utilisateur) session.getAttribute("user");
    if (user == null || user.getRole() != Utilisateur.Role.ADMIN) {
        response.sendRedirect(request.getContextPath() + "/auth?action=login");
        return;
    }
    List<Immeuble> offres = (List<Immeuble>) request.getAttribute("offres");
%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin - Gestion Immo</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen font-sans">

<!-- Navbar -->
<%--<nav class="bg-purple-700 text-white p-4 flex justify-between items-center sticky top-0 z-50 shadow-md">--%>
<%--    <div class="text-xl font-bold">Gestion Immo - Admin</div>--%>
<%--    <div class="flex items-center space-x-6">--%>
<%--        <nav class="bg-purple-700 text-white p-4 flex justify-between items-center sticky top-0 z-50 shadow-md">--%>
<%--            <div class="text-xl font-bold">Gestion Immo - Admin</div>--%>
<%--            <div class="flex items-center space-x-6">--%>
<%--                <a href="<%=request.getContextPath()%>/admin/dashboard" class="hover:text-purple-200 transition-colors">Dashboard</a>--%>
<%--                <a href="<%=request.getContextPath()%>/admin/utilisateurs" class="hover:text-purple-200 transition-colors">Utilisateurs</a>--%>
<%--                <a href="<%=request.getContextPath()%>/immeuble" class="hover:text-purple-200 transition-colors">Immeubles</a>--%>
<%--                <a href="<%=request.getContextPath()%>/admin/unites" class="hover:text-purple-200 transition-colors">Unités de Location</a>--%>
<%--                <a href="<%=request.getContextPath()%>/admin/contrats" class="hover:text-purple-200 transition-colors">Contrats</a>--%>
<%--                <a href="<%=request.getContextPath()%>/admin/paiements" class="hover:text-purple-200 transition-colors">Paiements</a>--%>
<%--                <a href="<%=request.getContextPath()%>/auth?action=logout" class="bg-white text-purple-700 px-4 py-2 rounded-lg shadow hover:bg-purple-50 transition-colors">Déconnexion</a>--%>
<%--            </div>--%>
<%--        </nav>--%>

<%--    </div>--%>
<%--</nav>--%>

<!-- Contenu principal -->
<div class="container mx-auto px-6 py-10">
    <h1 class="text-3xl font-bold mb-8">Bienvenue, <%= user.getNom() %></h1>

    <!-- Statistiques principales -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6 mb-10">
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-2xl transition-shadow transform hover:-translate-y-1">
            <h2 class="font-semibold text-lg mb-2">Nombre Utilisateurs</h2>
            <p class="text-3xl font-bold text-purple-600">125</p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-2xl transition-shadow transform hover:-translate-y-1">
            <h2 class="font-semibold text-lg mb-2">Nombre Immeubles</h2>
            <p class="text-3xl font-bold text-green-600">50</p>
        </div>
        <div class="bg-white p-6 rounded-xl shadow-lg hover:shadow-2xl transition-shadow transform hover:-translate-y-1">
            <h2 class="font-semibold text-lg mb-2">Paiements en attente</h2>
            <p class="text-3xl font-bold text-red-600">30</p>
        </div>
    </div>

    <!-- Liste des utilisateurs récents -->
    <div class="bg-white p-6 rounded-xl shadow-lg mb-10">
        <h2 class="text-2xl font-bold mb-4">Utilisateurs récents</h2>
        <table class="min-w-full divide-y divide-gray-200">
            <thead>
            <tr>
                <th class="px-6 py-3 text-left text-sm font-medium text-gray-700">Nom</th>
                <th class="px-6 py-3 text-left text-sm font-medium text-gray-700">Email</th>
                <th class="px-6 py-3 text-left text-sm font-medium text-gray-700">Rôle</th>
                <th class="px-6 py-3 text-left text-sm font-medium text-gray-700">Date Inscription</th>
            </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
            <tr>
                <td class="px-6 py-4">Thierno Bah</td>
                <td class="px-6 py-4">thierno@example.com</td>
                <td class="px-6 py-4">Admin</td>
                <td class="px-6 py-4">10-09-2025</td>
            </tr>
            <tr>
                <td class="px-6 py-4">Aissatou Diallo</td>
                <td class="px-6 py-4">aissatou@example.com</td>
                <td class="px-6 py-4">Propriétaire</td>
                <td class="px-6 py-4">09-09-2025</td>
            </tr>
            </tbody>
        </table>
    </div>

    <!-- Paiements récents -->
    <div class="bg-white p-6 rounded-xl shadow-lg">
        <h2 class="text-2xl font-bold mb-4">Paiements récents</h2>
        <ul class="space-y-2">
            <li class="flex justify-between bg-purple-50 p-4 rounded-lg shadow-sm">
                <span>Loyer Septembre - Appartement 101</span>
                <span class="font-semibold text-red-600">En attente</span>
            </li>
            <li class="flex justify-between bg-purple-50 p-4 rounded-lg shadow-sm">
                <span>Loyer Août - Appartement 203</span>
                <span class="font-semibold text-green-600">Payé</span>
            </li>
        </ul>
    </div>
</div>

</body>
</html>
