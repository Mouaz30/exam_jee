package com.gestionimmo.exam_jee.model;

import javax.persistence.*;

@Entity
@Table(name = "unite_location")
public class UniteLocation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String numero;

    @Column(name = "nombre_pieces")
    private Integer nombrePieces;

    private Double superficie;

    @Column(name = "loyer_mensuel")
    private Double loyerMensuel;

    private boolean disponible;

    private String description;

    @Column(length = 255)
    private String photo;

    // Plusieurs unités peuvent appartenir à un immeuble
    @ManyToOne
    @JoinColumn(name = "immeuble_id")
    private Immeuble immeuble;

    // Constructeurs
    public UniteLocation() {}

    public UniteLocation(String numero, Integer nombrePieces, Double superficie, Double loyerMensuel, Immeuble immeuble) {
        this.numero = numero;
        this.nombrePieces = nombrePieces;
        this.superficie = superficie;
        this.loyerMensuel = loyerMensuel;
        this.immeuble = immeuble;
        this.disponible = true; // par défaut disponible
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNumero() { return numero; }
    public void setNumero(String numero) { this.numero = numero; }

    public Integer getNombrePieces() { return nombrePieces; }
    public void setNombrePieces(Integer nombrePieces) { this.nombrePieces = nombrePieces; }

    public Double getSuperficie() { return superficie; }
    public void setSuperficie(Double superficie) { this.superficie = superficie; }

    public Double getLoyerMensuel() { return loyerMensuel; }
    public void setLoyerMensuel(Double loyerMensuel) { this.loyerMensuel = loyerMensuel; }

    public boolean isDisponible() { return disponible; }
    public void setDisponible(boolean disponible) { this.disponible = disponible; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getPhoto() { return photo; }
    public void setPhoto(String photo) { this.photo = photo; }

    public Immeuble getImmeuble() { return immeuble; }
    public void setImmeuble(Immeuble immeuble) { this.immeuble = immeuble; }

    public Double getLoyer() { return loyerMensuel; }
}
