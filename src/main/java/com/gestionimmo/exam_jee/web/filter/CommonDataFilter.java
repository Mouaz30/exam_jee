package com.gestionimmo.exam_jee.web.filter;

import com.gestionimmo.exam_jee.repository.ImmeubleRepository;
import com.gestionimmo.exam_jee.model.Immeuble;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.List;

// Appliquer à toutes les requêtes (ou restreindre aux pages JSP via urlPatterns)
@WebFilter("/*")
public class CommonDataFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException { }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        // Charger les "offres" depuis la BDD (via repo)
        ImmeubleRepository repo = null;
        try {
            repo = new ImmeubleRepository();
            List<Immeuble> offres = repo.getAll();
            // on met dans request scope pour que les includes JSP y aient accès
            request.setAttribute("offres", offres);
        } catch (Exception e) {
            // loger si besoin
        } finally {
            if (repo != null) repo.close();
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() { }
}
