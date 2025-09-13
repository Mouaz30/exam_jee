package com.gestionimmo.exam_jee.web.page_proprietaire;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ImmeubleProprietaireServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "add":
                request.getRequestDispatcher("/page_proprietaire/immeubles/add.jsp").forward(request, response);
                break;
            case "edit":
                request.getRequestDispatcher("/page_proprietaire/immeubles/edit.jsp").forward(request, response);
                break;
            default:
                request.getRequestDispatcher("/page_proprietaire/immeubles/list.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
