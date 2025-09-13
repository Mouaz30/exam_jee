package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.ContratLocation;
import com.gestionimmo.exam_jee.repository.ContratLocationRepository;
import com.gestionimmo.exam_jee.repository.UniteLocationRepository;
import com.gestionimmo.exam_jee.repository.UtilisateurRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/admin/contrats")
public class ContratLocationServlet extends HttpServlet {

    private ContratLocationRepository contratRepo = new ContratLocationRepository();
    private UtilisateurRepository utilisateurRepo = new UtilisateurRepository();
    private UniteLocationRepository uniteRepo = new UniteLocationRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        try {
            if (action == null || action.equals("list")) {
                List<ContratLocation> contrats = contratRepo.getAll();
                req.setAttribute("contrats", contrats);
                req.getRequestDispatcher("/WEB-INF/page_admin/contrats/list.jsp").forward(req, resp);

            } else if (action.equals("add")) {
                req.setAttribute("locataires", utilisateurRepo.getLocataires());
                req.setAttribute("unites", uniteRepo.getAll());
                req.getRequestDispatcher("/WEB-INF/page_admin/contrats/add.jsp").forward(req, resp);

            } else if (action.equals("edit")) {
                Long id = Long.parseLong(req.getParameter("id"));
                ContratLocation contrat = contratRepo.findById(id);
                req.setAttribute("contrat", contrat);
                req.setAttribute("locataires", utilisateurRepo.getLocataires());
                req.setAttribute("unites", uniteRepo.getAll());
                req.getRequestDispatcher("/WEB-INF/page_admin/contrats/edit.jsp").forward(req, resp);

            } else if (action.equals("delete")) {
                Long id = Long.parseLong(req.getParameter("id"));
                contratRepo.delete(id);
                resp.sendRedirect(req.getContextPath() + "/admin/contrats");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.getWriter().write("Erreur dans le servlet ContratLocationServlet : " + ex.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        try {
            ContratLocation contrat;
            if ("add".equals(action)) {
                contrat = new ContratLocation();
            } else if ("edit".equals(action)) {
                Long id = Long.parseLong(req.getParameter("id"));
                contrat = contratRepo.findById(id);
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/contrats");
                return;
            }

            // Remplissage du contrat
            contrat.setLocataire(utilisateurRepo.getById(Long.parseLong(req.getParameter("locataireId"))));
            contrat.setUnite(uniteRepo.getById(Long.parseLong(req.getParameter("uniteId"))));
            contrat.setDateDebut(LocalDate.parse(req.getParameter("dateDebut")));
            contrat.setDateFin(LocalDate.parse(req.getParameter("dateFin")));

            // Loyer obligatoire
            String loyerStr = req.getParameter("loyerMensuel");
            Double loyer = 0.0;
            if (loyerStr != null && !loyerStr.isEmpty()) {
                try { loyer = Double.parseDouble(loyerStr); } catch (NumberFormatException ignored) {}
            }
            contrat.setLoyerMensuel(loyer);

            // Sauvegarde
            if ("add".equals(action)) contratRepo.add(contrat);
            else contratRepo.update(contrat);

            resp.sendRedirect(req.getContextPath() + "/admin/contrats");
        } catch (Exception ex) {
            ex.printStackTrace();
            resp.getWriter().write("Erreur lors du traitement POST : " + ex.getMessage());
        }
    }
}
