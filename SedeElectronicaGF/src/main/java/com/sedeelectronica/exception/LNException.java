package com.sedeelectronica.exception;

/**
 * Excepción personalizada para errores de lógica de negocio
 */
public class LNException extends Exception {
    
    private static final long serialVersionUID = 1L;
    
    public LNException() {
        super();
    }
    
    public LNException(String mensaje) {
        super(mensaje);
    }
    
    public LNException(String mensaje, Throwable causa) {
        super(mensaje, causa);
    }
    
    public LNException(Throwable causa) {
        super(causa);
    }
}
