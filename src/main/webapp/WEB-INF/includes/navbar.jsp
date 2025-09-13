<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!-- Navbar réutilisable. Adaptée selon le rôle de l'utilisateur -->
<nav class="bg-gray-800 text-white sticky top-0 z-50 shadow-md">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16">

            <!-- Logo et liens principaux -->
            <div class="flex items-center">
                <a href="${pageContext.request.contextPath}/" class="text-xl font-bold mr-6">Gestion Immo</a>

                <!-- Liens publics -->
                <div class="hidden md:flex space-x-4">
                    <a href="${pageContext.request.contextPath}/" class="hover:underline">Accueil</a>
                    <a href="${pageContext.request.contextPath}/offres" class="hover:underline">Offres</a>
                </div>

                <!-- Liens selon rôle -->
                <c:choose>
                    <c:when test="${not empty sessionScope.user and sessionScope.user.role == 'ADMIN'}">
                        <div class="hidden md:flex space-x-4 ml-6">
                            <a href="${pageContext.request.contextPath}/admin/dashboard" class="hover:underline">Dashboard</a>
                            <a href="${pageContext.request.contextPath}/admin/utilisateurs?action=list" class="hover:underline">Utilisateurs</a>
                            <a href="${pageContext.request.contextPath}/immeuble?action=list" class="hover:underline">Immeubles</a>
                            <a href="${pageContext.request.contextPath}/admin/unites?action=list" class="hover:underline">Unités</a>
                            <a href="${pageContext.request.contextPath}/admin/contrats?action=list" class="hover:underline">Contrats</a>
                            <a href="${pageContext.request.contextPath}/admin/paiements?action=list" class="hover:underline">Paiements</a>
                        </div>
                    </c:when>

                    <%-- PROPRIETAIRE --%>
                    <c:when test="${not empty sessionScope.user and sessionScope.user.role == 'PROPRIETAIRE'}">
                        <div class="hidden md:flex space-x-4 ml-6">
                            <a href="${pageContext.request.contextPath}/proprietaire/dashboard" class="hover:underline">Dashboard</a>
                            <a href="${pageContext.request.contextPath}/proprietaire/immeubles?action=list" class="hover:underline">Mes Immeubles</a>
                            <a href="${pageContext.request.contextPath}/proprietaire/unites?action=list" class="hover:underline">Mes Unités</a>
                            <a href="${pageContext.request.contextPath}/proprietaire/locations?action=list" class="hover:underline">Locations</a>
                            <a href="${pageContext.request.contextPath}/proprietaire/locataires?action=list" class="hover:underline">Locataires</a>
                        </div>
                    </c:when>

                    <%-- LOCATAIRE --%>
                    <c:when test="${not empty sessionScope.user and sessionScope.user.role == 'LOCATAIRE'}">
                        <div class="hidden md:flex space-x-4 ml-6">
                            <a href="${pageContext.request.contextPath}/locataire/dashboard" class="hover:underline">Mon Dashboard</a>
                            <a href="${pageContext.request.contextPath}/locataire/contrats?action=list" class="hover:underline">Mes Contrats</a>
                            <a href="${pageContext.request.contextPath}/locataire/paiements?action=list" class="hover:underline">Mes Paiements</a>
                            <a href="${pageContext.request.contextPath}/locataire/offres" class="hover:underline">Consulter Offres</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="hidden md:flex space-x-4 ml-6">
                            <a href="${pageContext.request.contextPath}/auth?action=login" class="hover:underline">Connexion</a>
                            <a href="${pageContext.request.contextPath}/auth?action=register" class="hover:underline">Inscription</a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Droite: utilisateur / déconnexion -->
            <div class="flex items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span class="mr-4 hidden sm:inline">Bonjour, <strong>${sessionScope.user.nom}</strong></span>
                        <a href="${pageContext.request.contextPath}/auth?action=logout"
                           class="bg-white text-gray-800 px-3 py-1 rounded shadow-sm hover:bg-gray-100">Déconnexion</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/auth?action=login"
                           class="bg-white text-gray-800 px-3 py-1 rounded shadow-sm hover:bg-gray-100">Connexion</a>
                    </c:otherwise>
                </c:choose>
            </div>

        </div>
    </div>
</nav>
