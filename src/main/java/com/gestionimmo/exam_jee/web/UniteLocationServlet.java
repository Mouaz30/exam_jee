package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.Immeuble;
import com.gestionimmo.exam_jee.model.UniteLocation;
import com.gestionimmo.exam_jee.repository.ImmeubleRepository;
import com.gestionimmo.exam_jee.repository.UniteLocationRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

@WebServlet("/admin/unites")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 20 * 1024 * 1024
)
public class UniteLocationServlet extends HttpServlet {

    private UniteLocationRepository uniteRepo = new UniteLocationRepository();
    private ImmeubleRepository immeubleRepo = new ImmeubleRepository();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action") != null ? req.getParameter("action") : "list";

        switch (action) {
            case "list":
                List<UniteLocation> unites = uniteRepo.getAll();
                req.setAttribute("unites", unites);
                req.getRequestDispatcher("/WEB-INF/page_admin/unite/list.jsp").forward(req, resp);
                break;

            case "add":
                List<Immeuble> immeubles = immeubleRepo.getAll();
                req.setAttribute("immeubles", immeubles);
                req.getRequestDispatcher("/WEB-INF/page_admin/unite/add.jsp").forward(req, resp);
                break;

            case "edit":
                try {
                    Long id = Long.parseLong(req.getParameter("id"));
                    UniteLocation unite = uniteRepo.getById(id);
                    List<Immeuble> immeublesEdit = immeubleRepo.getAll();
                    req.setAttribute("unite", unite);
                    req.setAttribute("immeubles", immeublesEdit);
                    req.getRequestDispatcher("/WEB-INF/page_admin/unite/edit.jsp").forward(req, resp);
                } catch (NumberFormatException e) {
                    resp.sendRedirect(req.getContextPath() + "/admin/unites");
                }
                break;

            case "delete":
                try {
                    Long id = Long.parseLong(req.getParameter("id"));
                    UniteLocation unite = uniteRepo.getById(id);
                    if (unite != null && unite.getPhoto() != null) {
                        String uploadPath = getServletContext().getRealPath("/uploads/unites/");
                        File file = new File(uploadPath + unite.getPhoto().substring(unite.getPhoto().lastIndexOf("/") + 1));
                        if (file.exists()) file.delete();
                    }
                    uniteRepo.delete(id);
                } catch (NumberFormatException ignored) {}
                resp.sendRedirect(req.getContextPath() + "/admin/unites");
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/admin/unites");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("save".equals(action)) {
            UniteLocation unite = new UniteLocation();
            setFieldsFromRequest(req, unite);
            uniteRepo.add(unite);
        } else if ("update".equals(action)) {
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                UniteLocation unite = uniteRepo.getById(id);
                if (unite != null) {
                    setFieldsFromRequest(req, unite);
                    uniteRepo.update(unite);
                }
            } catch (NumberFormatException ignored) {}
        }

        resp.sendRedirect(req.getContextPath() + "/admin/unites");
    }

    private void setFieldsFromRequest(HttpServletRequest req, UniteLocation unite) throws IOException, ServletException {
        unite.setNumero(req.getParameter("numero"));

        try {
            unite.setNombrePieces(Integer.parseInt(req.getParameter("nombrePieces")));
        } catch (NumberFormatException e) {
            unite.setNombrePieces(null);
        }

        try {
            unite.setSuperficie(Double.parseDouble(req.getParameter("superficie")));
        } catch (NumberFormatException e) {
            unite.setSuperficie(null);
        }

        try {
            unite.setLoyerMensuel(Double.parseDouble(req.getParameter("loyerMensuel")));
        } catch (NumberFormatException e) {
            unite.setLoyerMensuel(0.0);
        }

        unite.setDisponible("on".equals(req.getParameter("disponible")));
        unite.setDescription(req.getParameter("description"));

        // Affecter l'immeuble depuis la base pour éviter problème de transient entity
        try {
            Long immeubleId = Long.parseLong(req.getParameter("immeubleId"));
            Immeuble immeuble = immeubleRepo.getById(immeubleId); // récupère l’immeuble persistant
            unite.setImmeuble(immeuble);
        } catch (NumberFormatException ignored) {}

        // Gestion de la photo
        Part filePart = req.getPart("photo");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("/uploads/unites/");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            filePart.write(uploadPath + fileName);
            unite.setPhoto("/uploads/unites/" + fileName);
        }
    }
}
