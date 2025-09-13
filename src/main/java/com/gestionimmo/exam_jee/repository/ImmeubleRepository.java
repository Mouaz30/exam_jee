package com.gestionimmo.exam_jee.repository;

import com.gestionimmo.exam_jee.model.Immeuble;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.TypedQuery;
import java.util.List;

public class ImmeubleRepository implements IImmeubleDao<Immeuble, Long> {

    private EntityManagerFactory emf;
    private EntityManager em;

    public ImmeubleRepository() {
        // "examPU" doit correspondre au nom défini dans persistence.xml
        emf = Persistence.createEntityManagerFactory("examPU");
        em = emf.createEntityManager();
    }

    @Override
    public List<Immeuble> getAll() {
        TypedQuery<Immeuble> query = em.createQuery("SELECT i FROM Immeuble i", Immeuble.class);
        return query.getResultList();
    }

    @Override
    public Immeuble getById(Long id) {
        return em.find(Immeuble.class, id);
    }

    @Override
    public void add(Immeuble immeuble) {
        em.getTransaction().begin();
        em.persist(immeuble);
        em.getTransaction().commit();
    }

    @Override
    public void update(Immeuble immeuble) {
        em.getTransaction().begin();
        em.merge(immeuble);
        em.getTransaction().commit();
    }

    @Override
    public void delete(Long id) {
        em.getTransaction().begin();
        Immeuble immeuble = getById(id);
        if (immeuble != null) {
            em.remove(immeuble);
        }
        em.getTransaction().commit();
    }

    // Rechercher des immeubles par mot-clé (nom, ville, description)
    public List<Immeuble> search(String keyword) {
        TypedQuery<Immeuble> query = em.createQuery(
                "SELECT i FROM Immeuble i WHERE " +
                        "LOWER(i.nom) LIKE :kw OR " +
                        "LOWER(i.ville) LIKE :kw OR " +
                        "LOWER(i.description) LIKE :kw", Immeuble.class);
        query.setParameter("kw", "%" + keyword.toLowerCase() + "%");
        return query.getResultList();
    }

    /**
     * Récupère tous les immeubles avec leurs unités associées pour éviter LazyInitializationException
     */
    public List<Immeuble> getAllWithUnites() {
        EntityManager em = emf.createEntityManager();
        List<Immeuble> list = em.createQuery(
                "SELECT DISTINCT i FROM Immeuble i LEFT JOIN FETCH i.unites", Immeuble.class
        ).getResultList();
        em.close();
        return list;
    }

    /**
     * Fermer EntityManager et EntityManagerFactory
     */
    public void close() {
        if (em.isOpen()) em.close();
        if (emf.isOpen()) emf.close();
    }
}
