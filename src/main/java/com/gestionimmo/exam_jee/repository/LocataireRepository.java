package com.gestionimmo.exam_jee.repository;

import com.gestionimmo.exam_jee.model.ContratLocation;
import com.gestionimmo.exam_jee.model.Utilisateur;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class LocataireRepository implements IGenericDao<Utilisateur, Long> {

    // Base de données simulée en mémoire
    private final List<Utilisateur> locataires = new ArrayList<>();
    private final List<ContratLocation> contrats = new ArrayList<>();

    public LocataireRepository() {
        // Exemple de locataire
        Utilisateur u1 = new Utilisateur();
        u1.setId(1L);
        u1.setNom("Thierno Bah");
        u1.setEmail("thierno@example.com");
        u1.setRole(Utilisateur.Role.LOCATAIRE);
        locataires.add(u1);

        // Exemple de contrat pour le locataire
        ContratLocation c1 = new ContratLocation();
        c1.setId(1L);
        c1.setLocataire(u1);
        c1.setActif(true);
        c1.setPaiementEnAttente(true);
        contrats.add(c1);
    }

    @Override
    public List<Utilisateur> getAll() {
        return new ArrayList<>(locataires);
    }

    @Override
    public Utilisateur getById(Long id) {
        return locataires.stream()
                .filter(u -> u.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    @Override
    public void add(Utilisateur u) {
        locataires.add(u);
    }

    @Override
    public void update(Utilisateur u) {
        locataires.replaceAll(existing -> existing.getId().equals(u.getId()) ? u : existing);
    }

    @Override
    public void delete(Long id) {
        locataires.removeIf(u -> u.getId().equals(id));
        contrats.removeIf(c -> c.getLocataire().getId().equals(id));
    }

    @Override
    public List<Utilisateur> search(String keyword) {
        return locataires.stream()
                .filter(u -> u.getNom().toLowerCase().contains(keyword.toLowerCase())
                        || u.getEmail().toLowerCase().contains(keyword.toLowerCase()))
                .collect(Collectors.toList());
    }

    @Override
    public ContratLocation findById(Long id) {
        return contrats.stream()
                .filter(c -> c.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    // Méthodes utilitaires pour le dashboard
    public int getTotalUnitesLoue(Long locataireId) {
        return (int) contrats.stream()
                .filter(c -> c.getLocataire().getId().equals(locataireId))
                .count();
    }

    public int getContratsActifs(Long locataireId) {
        return (int) contrats.stream()
                .filter(c -> c.getLocataire().getId().equals(locataireId) && c.isActif())
                .count();
    }

    public int getPaiementsEnAttente(Long locataireId) {
        return (int) contrats.stream()
                .filter(c -> c.getLocataire().getId().equals(locataireId) && c.isPaiementEnAttente())
                .count();
    }
}
