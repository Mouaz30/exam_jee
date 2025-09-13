package com.gestionimmo.exam_jee.repository;
import com.gestionimmo.exam_jee.model.Utilisateur;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.TypedQuery;
import java.util.List;

public class UtilisateurRepository {
    private EntityManagerFactory emf;
    private EntityManager em;

    public UtilisateurRepository() {
        emf = Persistence.createEntityManagerFactory("examPU");
        em = emf.createEntityManager();
    }

    public void add(Utilisateur user) {
        em.getTransaction().begin();
        em.persist(user);
        em.getTransaction().commit();
    }

    public Utilisateur getByEmail(String email) {
        TypedQuery<Utilisateur> query = em.createQuery(
                "SELECT u FROM Utilisateur u WHERE u.email = :email", Utilisateur.class);
        query.setParameter("email", email);
        return query.getResultStream().findFirst().orElse(null);
    }

    public void close() {
        if (em.isOpen()) em.close();
        if (emf.isOpen()) emf.close();
    }

    public Utilisateur getById(Long id) {
        return em.find(Utilisateur.class, id);
    }

    public void delete(Long id) {
        Utilisateur user = getById(id);
        if (user != null) {
            em.getTransaction().begin();
            em.remove(user);
            em.getTransaction().commit();
        }
    }

    public List<Utilisateur> getAll() {
        TypedQuery<Utilisateur> query = em.createQuery("SELECT u FROM Utilisateur u", Utilisateur.class);
        return query.getResultList();
    }

    public void update(Utilisateur user) {
        em.getTransaction().begin();
        em.merge(user);
        em.getTransaction().commit();
    }

    public List<Utilisateur> getLocataires() {
        TypedQuery<Utilisateur> query = em.createQuery(
                "SELECT u FROM Utilisateur u WHERE u.role = :role", Utilisateur.class
        );
        query.setParameter("role", Utilisateur.Role.LOCATAIRE); // Filtrer uniquement les locataires
        return query.getResultList();
    }
}
