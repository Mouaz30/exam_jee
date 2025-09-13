package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.Utilisateur;
import com.gestionimmo.exam_jee.model.Immeuble;
import com.gestionimmo.exam_jee.repository.ImmeubleRepository;
import com.gestionimmo.exam_jee.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AuthServlet extends HttpServlet {

    private final UtilisateurRepository utilisateurRepository = new UtilisateurRepository();
    private final ImmeubleRepository immeubleRepository = new ImmeubleRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action") != null ? req.getParameter("action") : "login";

        switch (action) {
            case "login":
                req.getRequestDispatcher("/WEB-INF/auth/login.jsp").forward(req, resp);
                break;

            case "register":
                req.getRequestDispatcher("/WEB-INF/auth/register.jsp").forward(req, resp);
                break;

            case "logout":
                HttpSession session = req.getSession(false);
                if (session != null) session.invalidate();
                resp.sendRedirect(req.getContextPath() + "/auth?action=login");
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/auth?action=login");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("login".equals(action)) {
            String email = req.getParameter("email");
            String motDePasse = req.getParameter("motDePasse");

            Utilisateur user = utilisateurRepository.getByEmail(email);

            if (user != null && user.getMotDePasse().equals(motDePasse)) {
                HttpSession session = req.getSession();
                session.setAttribute("user", user);

                switch (user.getRole()) {

                    case ADMIN:
                        req.getRequestDispatcher("/WEB-INF/dashboard/admin.jsp").forward(req, resp);
                        break;

                    case PROPRIETAIRE:
                        // Précharger les immeubles avec leurs unités
                        List<Immeuble> immeublesProp = immeubleRepository.getAllWithUnites();
                        int totalUnites = 0;
                        for (Immeuble i : immeublesProp) {
                            if (i.getUnites() != null) {
                                totalUnites += i.getUnites().size();
                            }
                        }

                        req.setAttribute("offres", immeublesProp);
                        req.setAttribute("totalUnites", totalUnites);

                        // Paiements reçus (exemple)
                        req.setAttribute("paiementsRecus", 20);

                        req.getRequestDispatcher("/WEB-INF/dashboard/proprietaire.jsp").forward(req, resp);
                        break;

                    case LOCATAIRE:
                        // Précharger les immeubles disponibles
                        List<Immeuble> immeublesLoc = immeubleRepository.getAllWithUnites();
                        int totalUnitesLoue = 0;
                        for (Immeuble i : immeublesLoc) {
                            if (i.getUnites() != null) {
                                totalUnitesLoue += i.getUnites().size();
                            }
                        }

                        req.setAttribute("offres", immeublesLoc);
                        req.setAttribute("totalUnitesLoue", totalUnitesLoue);

                        // Statistiques temporaires
                        req.setAttribute("contratsActifs", 2);
                        req.setAttribute("paiementsEnAttente", 1);

                        req.getRequestDispatcher("/WEB-INF/dashboard/locataire.jsp").forward(req, resp);
                        break;

                    default:
                        resp.sendRedirect(req.getContextPath() + "/auth?action=login");
                }

            } else {
                req.setAttribute("error", "Email ou mot de passe incorrect");
                req.getRequestDispatcher("/WEB-INF/auth/login.jsp").forward(req, resp);
            }

        } else if ("register".equals(action)) {
            String nom = req.getParameter("nom");
            String email = req.getParameter("email");
            String motDePasse = req.getParameter("motDePasse");
            String roleStr = req.getParameter("role");
            Utilisateur.Role role = Utilisateur.Role.valueOf(roleStr.toUpperCase());

            if (utilisateurRepository.getByEmail(email) != null) {
                req.setAttribute("error", "Email déjà utilisé");
                req.getRequestDispatcher("/WEB-INF/auth/register.jsp").forward(req, resp);
            } else {
                Utilisateur newUser = new Utilisateur(nom, email, motDePasse, role);
                utilisateurRepository.add(newUser);
                resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            }
        }
    }

    @Override
    public void destroy() {
        utilisateurRepository.close();
        immeubleRepository.close();
    }
}
