<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!-- Footer réutilisable -->
<footer class="bg-gray-800 text-white mt-10">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 grid grid-cols-1 md:grid-cols-3 gap-8">

        <!-- Section 1: Logo + description -->
        <div>
            <h2 class="text-xl font-bold mb-2">Gestion Immo</h2>
            <p class="text-gray-300 text-sm">Votre solution complète pour la gestion des immeubles, locations et paiements.</p>
        </div>

        <!-- Section 2: Liens rapides -->
        <div>
            <h3 class="font-semibold mb-2">Liens rapides</h3>
            <ul class="space-y-1 text-gray-300 text-sm">
                <li><a href="${pageContext.request.contextPath}/" class="hover:underline">Accueil</a></li>
                <li><a href="${pageContext.request.contextPath}/offres" class="hover:underline">Offres</a></li>
                <c:if test="${not empty sessionScope.user}">
                    <c:choose>
                        <c:when test="${sessionScope.user.role == 'ADMIN'}">
                            <li><a href="${pageContext.request.contextPath}/admin/dashboard" class="hover:underline">Dashboard Admin</a></li>
                        </c:when>
                        <c:when test="${sessionScope.user.role == 'PROPRIETAIRE'}">
                            <li><a href="${pageContext.request.contextPath}/proprietaire/dashboard" class="hover:underline">Dashboard Propriétaire</a></li>
                        </c:when>
                        <c:when test="${sessionScope.user.role == 'LOCATAIRE'}">
                            <li><a href="${pageContext.request.contextPath}/locataire/dashboard" class="hover:underline">Mon Dashboard</a></li>
                        </c:when>
                    </c:choose>
                </c:if><footer class="bg-gray-800 text-white fixed bottom-0 w-full">
                <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 grid grid-cols-1 md:grid-cols-3 gap-6">

                    <!-- Section 1: À propos -->
                    <div>
                        <h3 class="font-semibold mb-2">À propos</h3>
                        <p class="text-gray-300 text-sm">Gestion Immo, votre solution pour gérer vos immeubles, locataires et paiements en toute simplicité.</p>
                    </div>

                    <!-- Section 2: Liens rapides -->
                    <div>
                        <h3 class="font-semibold mb-2">Liens rapides</h3>
                        <ul class="text-gray-300 text-sm space-y-1">
                            <li><a href="#" class="hover:underline">Accueil</a></li>
                            <li><a href="#" class="hover:underline">Offres</a></li>
                            <li><a href="#" class="hover:underline">Dashboard</a></li>
                            <li><a href="#" class="hover:underline">Contact</a></li>
                        </ul>
                    </div>

                    <!-- Section 3: Contact / Réseaux sociaux -->
                    <div>
                        <h3 class="font-semibold mb-2">Contact</h3>
                        <p class="text-gray-300 text-sm">Email: contact@gestionimmo.com</p>
                        <p class="text-gray-300 text-sm">Téléphone: +221 77 123 45 67</p>
                        <div class="flex space-x-3 mt-3">
                            <a href="#" class="text-gray-300 hover:text-white"><i class="fab fa-facebook-f"></i></a>
                            <a href="#" class="text-gray-300 hover:text-white"><i class="fab fa-twitter"></i></a>
                            <a href="#" class="text-gray-300 hover:text-white"><i class="fab fa-instagram"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Copyright -->
                <div class="border-t border-gray-700 mt-6 py-4 text-center text-gray-400 text-sm">
                    &copy; 2025 Gestion Immo. Tous droits réservés.
                </div>
            </footer>

                <!-- Optionnel : inclure Font Awesome pour les icônes sociales -->
                <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
