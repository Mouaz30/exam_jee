package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.Immeuble;
import com.gestionimmo.exam_jee.repository.ImmeubleRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 20 * 1024 * 1024
)
public class ImmeubleServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ImmeubleRepository immeubleRepository;

    @Override
    public void init() throws ServletException {
        super.init();
        immeubleRepository = new ImmeubleRepository();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action") != null ? req.getParameter("action") : "list";

        switch (action) {
            case "list":
                List<Immeuble> immeubles = immeubleRepository.getAll();
                req.setAttribute("immeubles", immeubles);
                req.getRequestDispatcher("/WEB-INF/immeuble/list.jsp").forward(req, resp);
                break;

            case "add":
                req.getRequestDispatcher("/WEB-INF/immeuble/add.jsp").forward(req, resp);
                break;

            case "edit":
                try {
                    Long idEdit = Long.parseLong(req.getParameter("id"));
                    Immeuble immeuble = immeubleRepository.getById(idEdit);
                    req.setAttribute("immeuble", immeuble);
                    req.getRequestDispatcher("/WEB-INF/immeuble/edit.jsp").forward(req, resp);
                } catch (NumberFormatException e) {
                    resp.sendRedirect(req.getContextPath() + "/immeuble?action=list");
                }
                break;

            case "delete":
                try {
                    Long idDelete = Long.parseLong(req.getParameter("id"));
                    Immeuble immeuble = immeubleRepository.getById(idDelete);
                    if (immeuble != null && immeuble.getPhoto() != null) {
                        // Supprimer l’ancienne photo si elle existe
                        String uploadPath = getServletContext().getRealPath("/uploads/");
                        File file = new File(uploadPath, new File(immeuble.getPhoto()).getName());
                        if (file.exists()) file.delete();
                    }
                    immeubleRepository.delete(idDelete);
                } catch (NumberFormatException ignored) {}
                resp.sendRedirect(req.getContextPath() + "/immeuble?action=list");
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/immeuble?action=list");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("save".equals(action)) {
            Immeuble immeuble = new Immeuble();
            setImmeubleFieldsFromRequest(req, immeuble, false);
            immeubleRepository.add(immeuble);

        } else if ("update".equals(action)) {
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                Immeuble immeuble = immeubleRepository.getById(id);
                if (immeuble != null) {
                    setImmeubleFieldsFromRequest(req, immeuble, true);
                    immeubleRepository.update(immeuble);
                }
            } catch (NumberFormatException ignored) {}
        }

        resp.sendRedirect(req.getContextPath() + "/immeuble?action=list");
    }

    // Méthode utilitaire pour factoriser la récupération des champs
    private void setImmeubleFieldsFromRequest(HttpServletRequest req, Immeuble immeuble, boolean isUpdate)
            throws IOException, ServletException {

        immeuble.setNom(req.getParameter("nom"));
        immeuble.setAdresse(req.getParameter("adresse"));
        immeuble.setVille(req.getParameter("ville"));
        immeuble.setCodePostal(req.getParameter("codePostal"));
        immeuble.setDescription(req.getParameter("description"));
        immeuble.setEquipements(req.getParameter("equipements"));

        // Gestion du nombre d’étages
        String nbEtages = req.getParameter("nombreEtages");
        if (nbEtages != null && !nbEtages.isEmpty()) {
            try {
                immeuble.setNombreEtages(Integer.parseInt(nbEtages));
            } catch (NumberFormatException e) {
                immeuble.setNombreEtages(null);
            }
        }

        // Gestion du loyer
        String loyerStr = req.getParameter("loyer");
        if (loyerStr != null && !loyerStr.isEmpty()) {
            try {
                immeuble.setLoyer(Double.parseDouble(loyerStr));
            } catch (NumberFormatException e) {
                immeuble.setLoyer(0);
            }
        }

        // Gestion de la photo
        Part filePart = req.getPart("photo");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("/uploads/");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            // Supprimer l’ancienne photo si c’est une mise à jour
            if (isUpdate && immeuble.getPhoto() != null) {
                File oldFile = new File(uploadPath, new File(immeuble.getPhoto()).getName());
                if (oldFile.exists()) oldFile.delete();
            }

            filePart.write(uploadPath + fileName);
            immeuble.setPhoto("/uploads/" + fileName);
        }
    }

    @Override
    public void destroy() {
        if (immeubleRepository != null) {
            immeubleRepository.close();
        }
        super.destroy();
    }
}
