package com.gestionimmo.exam_jee.web.page_proprietaire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LocationProprietaireServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Liste des contrats/locations pour le propriétaire
        request.getRequestDispatcher("/page_proprietaire/locations/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
