package com.gestionimmo.exam_jee.model;



import javax.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "paiement")
public class Paiement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private Integer mois;

    private Integer annee;

    private Double montant;

    @Column(name = "date_paiement")
    private LocalDate datePaiement;

    @Enumerated(EnumType.STRING)
    private StatutPaiement statut = StatutPaiement.EN_ATTENTE;

    @Column(name = "mode_paiement")
    private String modePaiement;

    // Relation ManyToOne vers ContratLocation
    @ManyToOne
    @JoinColumn(name = "contrat_id")
    private ContratLocation contrat;

    // Constructeurs
    public Paiement() {}

    public Paiement(Integer mois, Integer annee, Double montant, ContratLocation contrat) {
        this.mois = mois;
        this.annee = annee;
        this.montant = montant;
        this.contrat = contrat;
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Integer getMois() { return mois; }
    public void setMois(Integer mois) { this.mois = mois; }

    public Integer getAnnee() { return annee; }
    public void setAnnee(Integer annee) { this.annee = annee; }

    public Double getMontant() { return montant; }
    public void setMontant(Double montant) { this.montant = montant; }

    public LocalDate getDatePaiement() { return datePaiement; }
    public void setDatePaiement(LocalDate datePaiement) { this.datePaiement = datePaiement; }

    public StatutPaiement getStatut() { return statut; }
    public void setStatut(StatutPaiement statut) { this.statut = statut; }

    public String getModePaiement() { return modePaiement; }
    public void setModePaiement(String modePaiement) { this.modePaiement = modePaiement; }

    public ContratLocation getContrat() { return contrat; }
    public void setContrat(ContratLocation contrat) { this.contrat = contrat; }

    // Méthodes utilitaires
    public LocalDate getDateEcheance() {
        return LocalDate.of(annee, mois, 5); // Échéance le 5 du mois
    }

    public boolean estEnRetard() {
        return statut == StatutPaiement.EN_RETARD ||
                (statut == StatutPaiement.EN_ATTENTE && LocalDate.now().isAfter(getDateEcheance()));
    }

    public void marquerCommePaye(String modePaiement) {
        this.statut = StatutPaiement.PAYE;
        this.modePaiement = modePaiement;
        this.datePaiement = LocalDate.now();
    }

    // Enum pour le statut du paiement
    public enum StatutPaiement {
        PAYE, EN_RETARD, EN_ATTENTE
    }
}
