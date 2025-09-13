package com.gestionimmo.exam_jee.web.page_locataire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class PaiementLocataireServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/paiements/list.jsp");
            dispatcher.forward(request, response);
        }
    }
}
