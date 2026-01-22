package com.sedeelectronica.model;

import java.io.Serializable;

/**
 * Clase para gestionar mensajes de éxito o error
 */
public class Mensaje implements Serializable {
    
    private static final long serialVersionUID = 1L;
    
    private boolean exito;
    private String titulo;
    private String descripcion;
    private String numeroRegistro;
    private String fechaRegistro;
    
    public Mensaje() {
    }
    
    public Mensaje(boolean exito, String titulo, String descripcion) {
        this.exito = exito;
        this.titulo = titulo;
        this.descripcion = descripcion;
    }
    
    public boolean isExito() {
        return exito;
    }
    
    public void setExito(boolean exito) {
        this.exito = exito;
    }
    
    public String getTitulo() {
        return titulo;
    }
    
    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }
    
    public String getDescripcion() {
        return descripcion;
    }
    
    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }
    
    public String getNumeroRegistro() {
        return numeroRegistro;
    }
    
    public void setNumeroRegistro(String numeroRegistro) {
        this.numeroRegistro = numeroRegistro;
    }
    
    public String getFechaRegistro() {
        return fechaRegistro;
    }
    
    public void setFechaRegistro(String fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }
}
