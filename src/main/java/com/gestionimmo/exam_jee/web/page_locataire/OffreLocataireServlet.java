package com.gestionimmo.exam_jee.web.page_locataire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class OffreLocataireServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/offres/list.jsp");
            dispatcher.forward(request, response);
        } else if (action.equals("detail")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/offres/detail.jsp");
            dispatcher.forward(request, response);
        }
    }
}
