package com.gestionimmo.exam_jee.web.page_locataire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ProfilLocataireServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/profil/list.jsp");
            dispatcher.forward(request, response);
        } else if (action.equals("edit")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/profil/profil.jsp");
            dispatcher.forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Exemple mise à jour profil
        String nom = request.getParameter("nom");
        String email = request.getParameter("email");
        String telephone = request.getParameter("telephone");

        // Ici, tu devrais mettre à jour en base de données
        request.setAttribute("message", "Profil mis à jour avec succès ✅");

        RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/profil/list.jsp");
        dispatcher.forward(request, response);
    }
}
