<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.gestionimmo.exam_jee.model.Immeuble" %>
<jsp:include page="/WEB-INF/includes/navbar.jsp" />

<%
    Immeuble immeuble = (Immeuble) request.getAttribute("immeuble");
    if(immeuble == null){
        response.sendRedirect(request.getContextPath() + "/offres");
        return;
    }
%>

<div class="container mx-auto px-6 py-10 pb-44">
    <h1 class="text-3xl font-bold mb-6"><%= immeuble.getNom() %></h1>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
        <!-- Image -->
        <img src="<%= immeuble.getPhoto() != null ? immeuble.getPhoto() : "https://via.placeholder.com/500x350" %>"
             alt="<%= immeuble.getNom() %>" class="rounded-lg w-full h-full object-cover">

        <!-- Informations -->
        <div>
            <p class="text-gray-700 mb-2"><strong>Ville:</strong> <%= immeuble.getVille() %></p>
            <p class="text-gray-700 mb-2"><strong>Adresse:</strong> <%= immeuble.getAdresse() %></p>
            <p class="text-gray-700 mb-2"><strong>Code Postal:</strong> <%= immeuble.getCodePostal() %></p>
            <p class="text-gray-700 mb-2"><strong>Description:</strong> <%= immeuble.getDescription() %></p>
            <p class="text-gray-700 mb-2"><strong>Équipements:</strong> <%= immeuble.getEquipements() %></p>
            <p class="text-green-600 font-bold mb-4"><strong>Loyer:</strong> <%= immeuble.getLoyer() %> FCFA/mois</p>

            <!-- Formulaire de demande de location -->
            <form action="${pageContext.request.contextPath}/locataire/locations/demande" method="post">
                <input type="hidden" name="immeubleId" value="<%= immeuble.getId() %>">
                <button type="submit"
                        class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                    Demander cette location
                </button>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
