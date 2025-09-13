package com.gestionimmo.exam_jee.web;

import com.gestionimmo.exam_jee.model.ImmeubleDTO;
import com.gestionimmo.exam_jee.model.Immeuble;
import com.gestionimmo.exam_jee.model.UniteLocation;
import com.gestionimmo.exam_jee.repository.ImmeubleRepository;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "IndexServlet", urlPatterns = {"/index"})
public class IndexServlet extends HttpServlet {

    private ImmeubleRepository immeubleRepo = new ImmeubleRepository();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Récupérer les immeubles avec leurs unités
        List<Immeuble> immeubles = immeubleRepo.getAllWithUnites();

        // 2. Transformer en DTO pour éviter LazyInitializationException
        List<ImmeubleDTO> immeubleDTOs = new ArrayList<>();
        for (Immeuble i : immeubles) {
            Double loyerPremiereUnite = null;
            Boolean dispoPremiereUnite = null;

            if (!i.getUnites().isEmpty()) {
                UniteLocation first = i.getUnites().get(0);
                loyerPremiereUnite = first.getLoyerMensuel();
                dispoPremiereUnite = first.isDisponible();
            }

            ImmeubleDTO dto = new ImmeubleDTO(
                    i.getId(),
                    i.getNom(),
                    i.getVille(),
                    i.getPhoto(),
                    loyerPremiereUnite,
                    dispoPremiereUnite
            );
            immeubleDTOs.add(dto);
        }

        // 3. Passer les DTOs à la vue
        request.setAttribute("immeubles", immeubleDTOs);
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
