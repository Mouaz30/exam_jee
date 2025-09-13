package com.gestionimmo.exam_jee.repository;

import com.gestionimmo.exam_jee.model.ContratLocation;
import com.gestionimmo.exam_jee.model.UniteLocation;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import java.util.List;

public class UniteLocationRepository implements IGenericDao<UniteLocation, Long> {
    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("examPU");

    @Override
    public List<UniteLocation> getAll() {
        EntityManager em = emf.createEntityManager();
        List<UniteLocation> list = em.createQuery("SELECT u FROM UniteLocation u", UniteLocation.class).getResultList();
        em.close();
        return list;
    }

    @Override
    public UniteLocation getById(Long id) {
        EntityManager em = emf.createEntityManager();
        UniteLocation u = em.find(UniteLocation.class, id);
        em.close();
        return u;
    }

    @Override
    public void add(UniteLocation u) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.persist(u);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public void update(UniteLocation u) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.merge(u);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        UniteLocation u = em.find(UniteLocation.class, id);
        if (u != null) em.remove(u);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public List<UniteLocation> search(String keyword) {
        EntityManager em = emf.createEntityManager();
        List<UniteLocation> list = em.createQuery(
                "SELECT u FROM UniteLocation u WHERE u.numero LIKE :kw OR u.description LIKE :kw",
                UniteLocation.class
        ).setParameter("kw", "%" + keyword + "%").getResultList();
        em.close();
        return list;
    }

    @Override
    public ContratLocation findById(Long id) {
        return null;
    }
}
