package com.gestionimmo.exam_jee.model;

import javax.persistence.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "contrat_location")
public class ContratLocation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "date_debut", nullable = false)
    private LocalDate dateDebut;

    @Column(name = "date_fin", nullable = false)
    private LocalDate dateFin;

    @Column(name = "loyer_mensuel", nullable = false)
    private Double loyerMensuel;

    private Double caution;

    @Enumerated(EnumType.STRING)
    private StatutContrat statut = StatutContrat.ACTIF;

    @OneToOne
    @JoinColumn(name = "unite_id", unique = true)
    private UniteLocation unite;

    @ManyToOne
    @JoinColumn(name = "locataire_id")
    private Utilisateur locataire;

    @OneToMany(mappedBy = "contrat", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Paiement> paiements = new ArrayList<>();

    // Attributs pour le suivi interne
    @Transient
    private boolean actif = true;

    @Transient
    private boolean paiementEnAttente = true;

    public ContratLocation() {}

    public ContratLocation(LocalDate dateDebut, LocalDate dateFin,
                           UniteLocation unite, Utilisateur locataire, Double caution) {
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.unite = unite;
        this.locataire = locataire;
        this.caution = caution;
        if (unite != null) {
            this.loyerMensuel = unite.getLoyerMensuel();
        }
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public LocalDate getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDate dateDebut) { this.dateDebut = dateDebut; }

    public LocalDate getDateFin() { return dateFin; }
    public void setDateFin(LocalDate dateFin) { this.dateFin = dateFin; }

    public Double getLoyerMensuel() { return loyerMensuel; }
    public void setLoyerMensuel(Double loyerMensuel) { this.loyerMensuel = loyerMensuel; }

    public Double getCaution() { return caution; }
    public void setCaution(Double caution) { this.caution = caution; }

    public StatutContrat getStatut() { return statut; }
    public void setStatut(StatutContrat statut) { this.statut = statut; }

    public UniteLocation getUnite() { return unite; }
    public void setUnite(UniteLocation unite) {
        this.unite = unite;
        if (unite != null) {
            this.loyerMensuel = unite.getLoyerMensuel();
        }
    }

    public Utilisateur getLocataire() { return locataire; }
    public void setLocataire(Utilisateur locataire) { this.locataire = locataire; }

    public List<Paiement> getPaiements() { return paiements; }
    public void setPaiements(List<Paiement> paiements) { this.paiements = paiements; }

    public void addPaiement(Paiement paiement) {
        paiements.add(paiement);
        paiement.setContrat(this);
    }

    // Méthodes utilitaires
    public boolean estActif() {
        return statut == StatutContrat.ACTIF && actif;
    }

    public long getDureeMois() {
        return java.time.temporal.ChronoUnit.MONTHS.between(
                dateDebut.atStartOfDay(),
                dateFin.atStartOfDay()
        );
    }

    // Méthodes vides complétées
    public void setContrat(ContratLocation contrat) {
        // inutile ici, peut servir pour une liaison bidirectionnelle si besoin
    }

    public void setMontant(double montant) {
        this.loyerMensuel = montant;
    }

    public void setMois(int mois) {
        // utile si tu veux stocker le mois pour un paiement particulier
    }

    public void setAnnee(int annee) {
        // utile si tu veux stocker l'année pour un paiement particulier
    }

    public boolean isActif() {
        return actif;
    }

    public boolean isPaiementEnAttente() {
        return paiementEnAttente;
    }

    public void setActif(boolean actif) {
        this.actif = actif;
        this.statut = actif ? StatutContrat.ACTIF : StatutContrat.RESILIE;
    }

    public void setPaiementEnAttente(boolean paiementEnAttente) {
        this.paiementEnAttente = paiementEnAttente;
    }

    public Immeuble getImmeuble() {
        if (this.unite != null) {
            return this.unite.getImmeuble();
        }
        return null;
    }

    // Enum pour le statut
    public enum StatutContrat {
        ACTIF, TERMINE, RESILIE
    }
}
