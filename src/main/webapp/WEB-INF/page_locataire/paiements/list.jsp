<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Paiement"%>
<%@ page import="java.util.List"%>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    List<Paiement> paiements = (List<Paiement>) request.getAttribute("paiements");
    if (paiements == null) paiements = new java.util.ArrayList<>();
%>

<div class="container mx-auto px-6 py-10">
    <h1 class="text-2xl font-bold mb-6">Mes Paiements</h1>

    <table class="min-w-full bg-white shadow rounded-lg overflow-hidden">
        <thead>
        <tr class="bg-gray-200 text-left">
            <th class="px-6 py-3">Contrat</th>
            <th class="px-6 py-3">Montant</th>
            <th class="px-6 py-3">Date</th>
            <th class="px-6 py-3">Statut</th>
            <th class="px-6 py-3">Actions</th>
        </tr>
        </thead>
        <tbody>
        <% for(Paiement p : paiements) { %>
        <tr class="border-b">
            <td class="px-6 py-4"><%= p.getContrat().getImmeuble().getNom() %></td>
            <td class="px-6 py-4"><%= p.getMontant() %> FCFA</td>
            <td class="px-6 py-4"><%= p.getDatePaiement() %></td>
            <td class="px-6 py-4"><%= p.getStatut() %></td>
            <td class="px-6 py-4">
                <a href="<%= request.getContextPath() %>/paiements/detail?id=<%= p.getId() %>" class="text-blue-500 hover:underline">Voir</a>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
