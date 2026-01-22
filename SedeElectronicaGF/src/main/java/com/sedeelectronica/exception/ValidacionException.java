package com.sedeelectronica.exception;

/**
 * Excepción personalizada para validación de datos
 */
public class ValidacionException extends Exception {
    
    private static final long serialVersionUID = 1L;
    
    public ValidacionException() {
        super();
    }
    
    public ValidacionException(String mensaje) {
        super(mensaje);
    }
    
    public ValidacionException(String mensaje, Throwable causa) {
        super(mensaje, causa);
    }
    
    public ValidacionException(Throwable causa) {
        super(causa);
    }
}
