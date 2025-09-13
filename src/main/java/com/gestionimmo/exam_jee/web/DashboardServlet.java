package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.Utilisateur;
import com.gestionimmo.exam_jee.model.Immeuble;
import com.gestionimmo.exam_jee.model.Paiement;
import com.gestionimmo.exam_jee.repository.UtilisateurRepository;
import com.gestionimmo.exam_jee.repository.ImmeubleRepository;
import com.gestionimmo.exam_jee.repository.PaiementRepository;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class DashboardServlet extends HttpServlet {

    private UtilisateurRepository utilisateurRepo;
    private ImmeubleRepository immeubleRepo;
    private PaiementRepository paiementRepo;

    @Override
    public void init() throws ServletException {
        utilisateurRepo = new UtilisateurRepository();
        immeubleRepo = new ImmeubleRepository();
        paiementRepo = new PaiementRepository();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        Utilisateur user = (Utilisateur) session.getAttribute("user");
        if (user.getRole() != Utilisateur.Role.ADMIN) {
            resp.sendRedirect(req.getContextPath() + "/auth?action=login");
            return;
        }

        // Récupération des données pour le dashboard
        req.setAttribute("utilisateurs", utilisateurRepo.getAll());
        req.setAttribute("immeubles", immeubleRepo.getAll());
        req.setAttribute("paiements", paiementRepo.getAll());

        req.getRequestDispatcher("/WEB-INF/dashboard/admin.jsp").forward(req, resp);
    }

    @Override
    public void destroy() {
        utilisateurRepo.close();
        immeubleRepo.close();
        paiementRepo.close();
    }
}
