package com.gestionimmo.exam_jee.repository;

import com.gestionimmo.exam_jee.model.ContratLocation;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import java.util.List;

public class ContratLocationRepository implements IGenericDao<ContratLocation, Long> {
    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("examPU");

    @Override
    public List<ContratLocation> getAll() {
        EntityManager em = emf.createEntityManager();
        List<ContratLocation> list = em.createQuery("SELECT c FROM ContratLocation c", ContratLocation.class)
                .getResultList();
        em.close();
        return list;
    }

    @Override
    public ContratLocation getById(Long id) {
        EntityManager em = emf.createEntityManager();
        ContratLocation c = em.find(ContratLocation.class, id);
        em.close();
        return c;
    }

    @Override
    public void add(ContratLocation c) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.persist(c);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public void update(ContratLocation c) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.merge(c);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        ContratLocation c = em.find(ContratLocation.class, id);
        if (c != null) {
            em.remove(c);
        }
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public List<ContratLocation> search(String keyword) {
        EntityManager em = emf.createEntityManager();
        List<ContratLocation> list = em.createQuery(
                        "SELECT c FROM ContratLocation c WHERE c.locataire.nom LIKE :kw",
                        ContratLocation.class
                ).setParameter("kw", "%" + keyword + "%")
                .getResultList();
        em.close();
        return list;
    }

    // ✅ Implémentation de findById (alias de getById)
    public ContratLocation findById(Long id) {
        EntityManager em = emf.createEntityManager();
        ContratLocation c = em.find(ContratLocation.class, id);
        em.close();
        return c;
    }
}

