package com.sedeelectronica.model;

import java.io.Serializable;
import javax.persistence.*;

/**
 * POJO con anotaciones JPA/Hibernate para las entidades administrativas
 */
@Entity
@Table(name = "entidades")
public class Entidades implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_entidad")
    private int idEntidad;
    
    @Column(name = "nombre_entidad", nullable = false, length = 200, unique = true)
    private String nombreEntidad;
    
    public Entidades() {
    }
    
    public Entidades(int idEntidad, String nombreEntidad) {
        this.idEntidad = idEntidad;
        this.nombreEntidad = nombreEntidad;
    }
    
    public int getIdEntidad() {
        return idEntidad;
    }
    
    public void setIdEntidad(int idEntidad) {
        this.idEntidad = idEntidad;
    }
    
    public String getNombreEntidad() {
        return nombreEntidad;
    }
    
    public void setNombreEntidad(String nombreEntidad) {
        this.nombreEntidad = nombreEntidad;
    }
    
    @Override
    public String toString() {
        return "Entidades{" +
                "idEntidad=" + idEntidad +
                ", nombreEntidad='" + nombreEntidad + '\'' +
                '}';
    }
}
