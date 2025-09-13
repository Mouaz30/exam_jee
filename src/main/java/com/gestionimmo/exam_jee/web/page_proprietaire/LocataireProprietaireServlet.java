package com.gestionimmo.exam_jee.web.page_proprietaire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LocataireProprietaireServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Affiche la liste des locataires gérés par le propriétaire
        request.getRequestDispatcher("/page_proprietaire/locataires/list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
