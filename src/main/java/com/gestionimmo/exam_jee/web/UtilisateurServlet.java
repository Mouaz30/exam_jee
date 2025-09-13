package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.Utilisateur;
import com.gestionimmo.exam_jee.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/utilisateurs")
public class UtilisateurServlet extends HttpServlet {

    private final UtilisateurRepository utilisateurRepository = new UtilisateurRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action") != null ? req.getParameter("action") : "list";

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        switch (action) {
            case "list":
                List<Utilisateur> utilisateurs = utilisateurRepository.getAll();
                req.setAttribute("utilisateurs", utilisateurs);
                req.getRequestDispatcher("/WEB-INF/page_admin/utilisateurs/list.jsp").forward(req, resp);
                break;

            case "add":
                req.getRequestDispatcher("/WEB-INF/page_admin/utilisateurs/add.jsp").forward(req, resp);
                break;

            case "edit":
                Long id = Long.parseLong(req.getParameter("id"));
                Utilisateur user = utilisateurRepository.getById(id);
                if (user != null) {
                    req.setAttribute("utilisateur", user);
                    req.getRequestDispatcher("/WEB-INF/page_admin/utilisateurs/edit.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/utilisateurs?action=list");
                }
                break;

            case "delete":
                Long deleteId = Long.parseLong(req.getParameter("id"));
                utilisateurRepository.delete(deleteId);
                resp.sendRedirect(req.getContextPath() + "/utilisateurs?action=list");
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/utilisateurs?action=list");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            String nom = req.getParameter("nom");
            String email = req.getParameter("email");
            String motDePasse = req.getParameter("motDePasse");
            String roleStr = req.getParameter("role");
            Utilisateur.Role role = Utilisateur.Role.valueOf(roleStr.toUpperCase());

            Utilisateur newUser = new Utilisateur(nom, email, motDePasse, role);
            utilisateurRepository.add(newUser);
            resp.sendRedirect(req.getContextPath() + "/utilisateurs?action=list");

        } else if ("edit".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            Utilisateur user = utilisateurRepository.getById(id);

            if (user != null) {
                user.setNom(req.getParameter("nom"));
                user.setEmail(req.getParameter("email"));
                user.setMotDePasse(req.getParameter("motDePasse"));
                user.setRole(Utilisateur.Role.valueOf(req.getParameter("role").toUpperCase()));

                utilisateurRepository.update(user);
            }
            resp.sendRedirect(req.getContextPath() + "/utilisateurs?action=list");
        }
    }
}
