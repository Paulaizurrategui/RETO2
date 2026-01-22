package com.sedeelectronica.ln;

import com.sedeelectronica.dao.EntidadesDAO;
import com.sedeelectronica.dao.RegistrosDAO;
import com.sedeelectronica.exception.DAOException;
import com.sedeelectronica.exception.LNException;
import com.sedeelectronica.exception.ValidacionException;
import com.sedeelectronica.model.Entidades;
import com.sedeelectronica.model.Registros;

import java.util.List;

/**
 * Lógica de negocio para los registros con manejo de excepciones
 */
public class RegistrosLN {
    
    private EntidadesDAO entidadesDAO;
    private RegistrosDAO registrosDAO;
    
    public RegistrosLN() {
        this.entidadesDAO = new EntidadesDAO();
        this.registrosDAO = new RegistrosDAO();
    }
    
    /**
     * Obtiene todas las entidades administrativas
     */
    public List<Entidades> obtenerEntidades() throws LNException {
        try {
            return entidadesDAO.obtenerTodasEntidades();
        } catch (DAOException e) {
            throw new LNException("Error al obtener las entidades: " + e.getMessage(), e);
        }
    }
    
    /**
     * Obtiene una entidad por su ID
     */
    public Entidades obtenerEntidadPorId(int idEntidad) throws LNException {
        try {
            return entidadesDAO.obtenerEntidadPorId(idEntidad);
        } catch (DAOException e) {
            throw new LNException("Error al obtener la entidad: " + e.getMessage(), e);
        }
    }
    
    /**
     * Da de alta un nuevo registro
     */
    public String altaRegistro(Registros registro) throws LNException, ValidacionException {
        try {
            // Validar datos obligatorios
            validarDatos(registro);
            
            System.out.println("DEBUG: Validación exitosa. IdEntidad recibido: " + registro.getIdEntidad());
            
            // Obtener la entidad completa
            Entidades entidad = entidadesDAO.obtenerEntidadPorId(registro.getIdEntidad());
            System.out.println("DEBUG: Entidad obtenida: " + (entidad != null ? entidad.toString() : "null"));
            
            if (entidad == null) {
                throw new ValidacionException("La entidad seleccionada no existe (ID: " + registro.getIdEntidad() + ")");
            }
            
            // Asignar la entidad al registro
            registro.setEntidad(entidad);
            System.out.println("DEBUG: Entidad asignada al registro");
            
            // Generar número de registro
            String numeroRegistro = registrosDAO.generarNumeroRegistro();
            registro.setNumeroRegistro(numeroRegistro);
            System.out.println("DEBUG: Número de registro generado: " + numeroRegistro);
            
            // Insertar registro
            boolean exito = registrosDAO.insertarRegistro(registro);
            System.out.println("DEBUG: Resultado de inserción: " + exito);
            
            if (!exito) {
                throw new LNException("No se pudo insertar el registro");
            }
            
            return numeroRegistro;
            
        } catch (ValidacionException e) {
            System.err.println("ERROR DE VALIDACIÓN: " + e.getMessage());
            throw e;
        } catch (DAOException e) {
            System.err.println("ERROR DAO: " + e.getMessage());
            e.printStackTrace();
            throw new LNException("Error en la capa de acceso a datos: " + e.getMessage(), e);
        } catch (Exception e) {
            System.err.println("ERROR GENERAL: " + e.getMessage());
            e.printStackTrace();
            throw new LNException("Error al dar de alta el registro: " + e.getMessage(), e);
        }
    }
    
    /**
     * Busca un registro por su número
     */
    public Registros buscarRegistro(String numeroRegistro) throws LNException, ValidacionException {
        try {
            if (numeroRegistro == null || numeroRegistro.trim().isEmpty()) {
                throw new ValidacionException("El número de registro es obligatorio");
            }
            
            return registrosDAO.buscarRegistroPorNumero(numeroRegistro.trim());
            
        } catch (ValidacionException e) {
            throw e;
        } catch (DAOException e) {
            throw new LNException("Error al buscar el registro: " + e.getMessage(), e);
        }
    }
    
    /**
     * Valida que todos los datos obligatorios estén presentes
     */
    private void validarDatos(Registros registro) throws ValidacionException {
        if (registro == null) {
            throw new ValidacionException("El registro no puede ser nulo");
        }
        
        if (registro.getDniSolicitante() == null || registro.getDniSolicitante().trim().isEmpty()) {
            throw new ValidacionException("El DNI del solicitante es obligatorio");
        }
        
        if (registro.getNombreSolicitante() == null || registro.getNombreSolicitante().trim().isEmpty()) {
            throw new ValidacionException("El nombre del solicitante es obligatorio");
        }
        
        if (registro.getApellidosSolicitante() == null || registro.getApellidosSolicitante().trim().isEmpty()) {
            throw new ValidacionException("Los apellidos del solicitante son obligatorios");
        }
        
        if (registro.getTramite() == null || registro.getTramite().trim().isEmpty()) {
            throw new ValidacionException("El trámite es obligatorio");
        }
        
        if (registro.getIdEntidad() <= 0) {
            throw new ValidacionException("Debe seleccionar una entidad");
        }
    }
}
