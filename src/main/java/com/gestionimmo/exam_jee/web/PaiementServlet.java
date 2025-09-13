package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.ContratLocation;
import com.gestionimmo.exam_jee.model.Paiement;
import com.gestionimmo.exam_jee.repository.ContratLocationRepository;
import com.gestionimmo.exam_jee.repository.PaiementRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/paiements")
public class PaiementServlet extends HttpServlet {
    private PaiementRepository paiementRepo = new PaiementRepository();
    private ContratLocationRepository contratRepo = new ContratLocationRepository(); // pour récupérer les contrats

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            // Préparer le formulaire d'ajout
            req.setAttribute("contrats", contratRepo.getAll());
            req.getRequestDispatcher("/WEB-INF/page_admin/paiement/add.jsp").forward(req, resp);
        } else if ("edit".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            ContratLocation paiement = paiementRepo.findById(id);
            req.setAttribute("paiement", paiement);
            req.setAttribute("contrats", contratRepo.getAll());
            req.getRequestDispatcher("/WEB-INF/page_admin/paiement/edit.jsp").forward(req, resp);
        } else {
            // Liste des paiements par défaut
            List<Paiement> paiements = paiementRepo.getAll();
            req.setAttribute("paiements", paiements);
            req.getRequestDispatcher("/WEB-INF/page_admin/paiement/list.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            Paiement p = new Paiement();
            p.setContrat(contratRepo.findById(Long.parseLong(req.getParameter("contratId"))));
            p.setMontant(Double.parseDouble(req.getParameter("montant")));
            p.setMois(Integer.parseInt(req.getParameter("mois")));
            p.setAnnee(Integer.parseInt(req.getParameter("annee")));
            paiementRepo.add(p);
        } else if ("edit".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            ContratLocation p = paiementRepo.findById(id);
            p.setContrat(contratRepo.findById(Long.parseLong(req.getParameter("contratId"))));
            p.setMontant(Double.parseDouble(req.getParameter("montant")));
            p.setMois(Integer.parseInt(req.getParameter("mois")));
            p.setAnnee(Integer.parseInt(req.getParameter("annee")));
            paiementRepo.update(new Paiement());
        } else if ("delete".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            paiementRepo.delete(id);
        }

        resp.sendRedirect(req.getContextPath() + "/admin/paiements");
    }
}
