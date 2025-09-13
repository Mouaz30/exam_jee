<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Utilisateur" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    Utilisateur utilisateur = (Utilisateur) request.getAttribute("utilisateur");
%>

<div class="container mx-auto p-6">
    <h1 class="text-2xl font-bold mb-4">Modifier Utilisateur</h1>

    <form action="<%=request.getContextPath()%>/utilisateur?action=edit" method="post" class="space-y-4">
        <input type="hidden" name="id" value="<%= utilisateur.getId() %>">

        <input type="text" name="nom" placeholder="Nom" value="<%= utilisateur.getNom() %>" required class="border p-2 w-full">
        <input type="email" name="email" placeholder="Email" value="<%= utilisateur.getEmail() %>" required class="border p-2 w-full">
        <input type="password" name="motDePasse" placeholder="Mot de passe" value="<%= utilisateur.getMotDePasse() %>" required class="border p-2 w-full">

        <select name="role" class="border p-2 w-full">
            <option value="ADMIN" <%= utilisateur.getRole() == Utilisateur.Role.ADMIN ? "selected" : "" %>>Admin</option>
            <option value="PROPRIETAIRE" <%= utilisateur.getRole() == Utilisateur.Role.PROPRIETAIRE ? "selected" : "" %>>Propriétaire</option>
            <option value="LOCATAIRE" <%= utilisateur.getRole() == Utilisateur.Role.LOCATAIRE ? "selected" : "" %>>Locataire</option>
        </select>

        <button type="submit" class="bg-yellow-500 text-white px-4 py-2 rounded hover:bg-yellow-600">Mettre à jour</button>
    </form>
</div>
