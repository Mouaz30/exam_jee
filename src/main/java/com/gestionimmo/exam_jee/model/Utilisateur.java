package com.gestionimmo.exam_jee.model;



import javax.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "utilisateur")
public class Utilisateur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;

    @Column(unique = true, nullable = false)
    private String email;

    private String motDePasse;

    @Enumerated(EnumType.STRING) // stocké en texte dans la BD
    private Role role;

    private String telephone;

    @Column(name = "date_creation")
    private LocalDateTime dateCreation;

    // Un utilisateur (locataire) peut avoir plusieurs contrats
    @OneToMany(mappedBy = "locataire", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<ContratLocation> contrats = new ArrayList<>();

    // Un utilisateur (propriétaire) peut avoir plusieurs immeubles
    @OneToMany(mappedBy = "proprietaire", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Immeuble> immeubles = new ArrayList<>();

    // Constructeurs
    public Utilisateur() {
        this.dateCreation = LocalDateTime.now();
    }

    public Utilisateur(String nom, String email, String motDePasse, Role role) {
        this();
        this.nom = nom;
        this.email = email;
        this.motDePasse = motDePasse;
        this.role = role;
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMotDePasse() { return motDePasse; }
    public void setMotDePasse(String motDePasse) { this.motDePasse = motDePasse; }

    public Role getRole() { return role; }
    public void setRole(Role role) { this.role = role; }

    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }

    public LocalDateTime getDateCreation() { return dateCreation; }
    public void setDateCreation(LocalDateTime dateCreation) { this.dateCreation = dateCreation; }

    public List<ContratLocation> getContrats() { return contrats; }
    public void setContrats(List<ContratLocation> contrats) { this.contrats = contrats; }

    public List<Immeuble> getImmeubles() { return immeubles; }
    public void setImmeubles(List<Immeuble> immeubles) { this.immeubles = immeubles; }

    // Méthodes utilitaires pour gérer les relations
    public void addContrat(ContratLocation contrat) {
        contrats.add(contrat);
        contrat.setLocataire(this);
    }

    public void addImmeuble(Immeuble immeuble) {
        immeubles.add(immeuble);
        immeuble.setProprietaire(this);
    }

    // Enum stockée sous forme de texte
    public enum Role {
        ADMIN, PROPRIETAIRE, LOCATAIRE
    }
}
