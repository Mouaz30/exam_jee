package com.gestionimmo.exam_jee.web.page_locataire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LocationLocataireServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/locations/list.jsp");
            dispatcher.forward(request, response);
        } else if (action.equals("details")) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("/page_locataire/locations/details.jsp");
            dispatcher.forward(request, response);
        }
    }
}
