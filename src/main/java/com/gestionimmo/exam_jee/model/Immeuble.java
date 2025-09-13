package com.gestionimmo.exam_jee.model;

import javax.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "immeuble")
public class Immeuble {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;

    private String adresse;

    private Integer nombreEtages;

    private String ville;

    private String codePostal;

    @Column(length = 1000)
    private String description;

    @Column(length = 500)
    private String equipements;

    @Column(length = 255)
    private String photo;

    // Relation ManyToOne vers l'utilisateur propriétaire
    @ManyToOne
    @JoinColumn(name = "proprietaire_id")
    private Utilisateur proprietaire;

    // Relation OneToMany vers les unités de location
    @OneToMany(mappedBy = "immeuble", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<UniteLocation> unites = new ArrayList<>();

    @Column(nullable = false)
    private double loyer;

    // Constructeurs
    public Immeuble() { }

    public Immeuble(String nom, String adresse, String ville, String codePostal,
                    String description, String equipements, String photo) {
        this.nom = nom;
        this.adresse = adresse;
        this.ville = ville;
        this.codePostal = codePostal;
        this.description = description;
        this.equipements = equipements;
        this.photo = photo;
    }

    public Immeuble(String nom, String adresse, String ville, String codePostal,
                    String description, String equipements) {
        this(nom, adresse, ville, codePostal, description, equipements, null);
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getAdresse() { return adresse; }
    public void setAdresse(String adresse) { this.adresse = adresse; }

    public Integer getNombreEtages() { return nombreEtages; }
    public void setNombreEtages(Integer nombreEtages) { this.nombreEtages = nombreEtages; }

    public String getVille() { return ville; }
    public void setVille(String ville) { this.ville = ville; }

    public String getCodePostal() { return codePostal; }
    public void setCodePostal(String codePostal) { this.codePostal = codePostal; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getEquipements() { return equipements; }
    public void setEquipements(String equipements) { this.equipements = equipements; }

    public Utilisateur getProprietaire() { return proprietaire; }
    public void setProprietaire(Utilisateur proprietaire) { this.proprietaire = proprietaire; }

    public List<UniteLocation> getUnites() { return unites; }
    public void setUnites(List<UniteLocation> unites) { this.unites = unites; }

    public double getLoyer() { return loyer; }
    public void setLoyer(double loyer) { this.loyer = loyer; }

    public String getPhoto() { return photo; }
    public void setPhoto(String photo) { this.photo = photo; }

    // Méthodes utilitaires pour la relation bidirectionnelle
    public void addUnite(UniteLocation unite) {
        unites.add(unite);
        unite.setImmeuble(this);
        recalcLoyer();
    }

    public void removeUnite(UniteLocation unite) {
        unites.remove(unite);
        unite.setImmeuble(null);
        recalcLoyer();
    }

    /**
     * Recalcule le loyer total de l'immeuble à partir des unités disponibles
     */
    private void recalcLoyer() {
        this.loyer = unites.stream()
                .filter(UniteLocation::isDisponible)
                .mapToDouble(UniteLocation::getLoyerMensuel)
                .sum();
    }


    public int getNombrePieces() {
        if (this.unites == null || this.unites.isEmpty()) {
            return 0; // Aucun unité, donc 0 pièce
        }

        int totalPieces = 0;
        for (UniteLocation u : this.unites) {
            if (u.getNombrePieces() != null) {
                totalPieces += u.getNombrePieces();
            }
        }
        return totalPieces;
    }

}
