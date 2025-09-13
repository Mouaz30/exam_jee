package com.gestionimmo.exam_jee.repository;

import com.gestionimmo.exam_jee.model.ContratLocation;
import com.gestionimmo.exam_jee.model.Paiement;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import java.util.List;

public class PaiementRepository implements IGenericDao<Paiement, Long> {

    private EntityManagerFactory emf = Persistence.createEntityManagerFactory("examPU");

    @Override
    public List<Paiement> getAll() {
        EntityManager em = emf.createEntityManager();
        List<Paiement> list = em.createQuery("SELECT p FROM Paiement p", Paiement.class).getResultList();
        em.close();
        return list;
    }

    @Override
    public Paiement getById(Long id) {
        EntityManager em = emf.createEntityManager();
        Paiement p = em.find(Paiement.class, id);
        em.close();
        return p;
    }

    @Override
    public void add(Paiement p) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.persist(p);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public void update(Paiement p) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        em.merge(p);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public void delete(Long id) {
        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();
        Paiement p = em.find(Paiement.class, id);
        if (p != null) em.remove(p);
        em.getTransaction().commit();
        em.close();
    }

    @Override
    public List<Paiement> search(String keyword) {
        EntityManager em = emf.createEntityManager();
        List<Paiement> list = em.createQuery(
                "SELECT p FROM Paiement p WHERE CAST(p.mois AS string) LIKE :kw OR CAST(p.annee AS string) LIKE :kw",
                Paiement.class
        ).setParameter("kw", "%" + keyword + "%").getResultList();
        em.close();
        return list;
    }

    @Override
    public ContratLocation findById(Long id) {
        return getById(id).getContrat();
    }

    public void close() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }
}
