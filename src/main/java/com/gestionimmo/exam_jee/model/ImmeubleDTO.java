package com.gestionimmo.exam_jee.model;

public class ImmeubleDTO {
    private Long id;
    private String nom;
    private String ville;
    private String photo;
    private Double loyerPremiereUnite;
    private Boolean disponiblePremiereUnite;

    public ImmeubleDTO(Long id, String nom, String ville, String photo,
                       Double loyerPremiereUnite, Boolean disponiblePremiereUnite) {
        this.id = id;
        this.nom = nom;
        this.ville = ville;
        this.photo = photo;
        this.loyerPremiereUnite = loyerPremiereUnite;
        this.disponiblePremiereUnite = disponiblePremiereUnite;
    }

    // Getters / Setters
    public Long getId() { return id; }
    public String getNom() { return nom; }
    public String getVille() { return ville; }
    public String getPhoto() { return photo; }
    public Double getLoyerPremiereUnite() { return loyerPremiereUnite; }
    public Boolean getDisponiblePremiereUnite() { return disponiblePremiereUnite; }
}
