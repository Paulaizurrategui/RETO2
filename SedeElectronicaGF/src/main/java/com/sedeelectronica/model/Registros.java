package com.sedeelectronica.model;

import java.io.Serializable;
import java.time.LocalDateTime;
import javax.persistence.*;

/**
 * POJO con anotaciones JPA/Hibernate para los registros de trámites
 */
@Entity
@Table(name = "registros")
public class Registros implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @Column(name = "numero_registro", length = 20)
    private String numeroRegistro;
    
    @Column(name = "dni_solicitante", nullable = false, length = 10)
    private String dniSolicitante;
    
    @Column(name = "nombre_solicitante", nullable = false, length = 100)
    private String nombreSolicitante;
    
    @Column(name = "apellidos_solicitante", nullable = false, length = 200)
    private String apellidosSolicitante;
    
    @Column(name = "tramite", nullable = false, length = 200)
    private String tramite;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "id_entidad", nullable = false)
    private Entidades entidad;
    
    @Column(name = "fecha_registro", nullable = false)
    private LocalDateTime fechaRegistro;
    
    // Campo transitorio para mantener compatibilidad
    @Transient
    private int idEntidad;
    
    @Transient
    private String nombreEntidad;
    
    public Registros() {
    }
    
    public Registros(String numeroRegistro, String dniSolicitante, String nombreSolicitante,
                     String apellidosSolicitante, String tramite, Entidades entidad) {
        this.numeroRegistro = numeroRegistro;
        this.dniSolicitante = dniSolicitante;
        this.nombreSolicitante = nombreSolicitante;
        this.apellidosSolicitante = apellidosSolicitante;
        this.tramite = tramite;
        this.entidad = entidad;
    }
    
    public String getNumeroRegistro() {
        return numeroRegistro;
    }
    
    public void setNumeroRegistro(String numeroRegistro) {
        this.numeroRegistro = numeroRegistro;
    }
    
    public String getDniSolicitante() {
        return dniSolicitante;
    }
    
    public void setDniSolicitante(String dniSolicitante) {
        this.dniSolicitante = dniSolicitante;
    }
    
    public String getNombreSolicitante() {
        return nombreSolicitante;
    }
    
    public void setNombreSolicitante(String nombreSolicitante) {
        this.nombreSolicitante = nombreSolicitante;
    }
    
    public String getApellidosSolicitante() {
        return apellidosSolicitante;
    }
    
    public void setApellidosSolicitante(String apellidosSolicitante) {
        this.apellidosSolicitante = apellidosSolicitante;
    }
    
    public String getTramite() {
        return tramite;
    }
    
    public void setTramite(String tramite) {
        this.tramite = tramite;
    }
    
    public Entidades getEntidad() {
        return entidad;
    }
    
    public void setEntidad(Entidades entidad) {
        this.entidad = entidad;
        if (entidad != null) {
            this.idEntidad = entidad.getIdEntidad();
            this.nombreEntidad = entidad.getNombreEntidad();
        }
    }
    
    public int getIdEntidad() {
        if (idEntidad > 0) {
            return idEntidad;
        }
        return entidad != null ? entidad.getIdEntidad() : 0;
    }
    
    public void setIdEntidad(int idEntidad) {
        this.idEntidad = idEntidad;
    }
    
    public String getNombreEntidad() {
        return entidad != null ? entidad.getNombreEntidad() : nombreEntidad;
    }
    
    public void setNombreEntidad(String nombreEntidad) {
        this.nombreEntidad = nombreEntidad;
    }
    
    public LocalDateTime getFechaRegistro() {
        return fechaRegistro;
    }
    
    public void setFechaRegistro(LocalDateTime fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }
    
    @Override
    public String toString() {
        return "Registros{" +
                "numeroRegistro='" + numeroRegistro + '\'' +
                ", dniSolicitante='" + dniSolicitante + '\'' +
                ", nombreSolicitante='" + nombreSolicitante + '\'' +
                ", apellidosSolicitante='" + apellidosSolicitante + '\'' +
                ", tramite='" + tramite + '\'' +
                ", entidad=" + (entidad != null ? entidad.getNombreEntidad() : "null") +
                ", fechaRegistro=" + fechaRegistro +
                '}';
    }
}
