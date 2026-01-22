package com.sedeelectronica.exception;

/**
 * Excepción personalizada para errores de acceso a datos
 */
public class DAOException extends Exception {
    
    private static final long serialVersionUID = 1L;
    
    public DAOException() {
        super();
    }
    
    public DAOException(String mensaje) {
        super(mensaje);
    }
    
    public DAOException(String mensaje, Throwable causa) {
        super(mensaje, causa);
    }
    
    public DAOException(Throwable causa) {
        super(causa);
    }
}
