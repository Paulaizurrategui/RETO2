package com.sedeelectronica.dao;

import com.sedeelectronica.exception.DAOException;
import com.sedeelectronica.model.Registros;
import com.sedeelectronica.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.time.LocalDateTime;

/**
 * DAO con Hibernate para gestionar los registros de trámites
 */
public class RegistrosDAO {
    
    /**
     * Inserta un nuevo registro en la base de datos
     */
    public boolean insertarRegistro(Registros registro) throws DAOException {
        Session session = null;
        Transaction transaction = null;
        
        try {
            System.out.println("DEBUG DAO: Abriendo sesión de Hibernate...");
            session = HibernateUtil.getSessionFactory().openSession();
            System.out.println("DEBUG DAO: Sesión abierta, iniciando transacción...");
            transaction = session.beginTransaction();
            
            // Establecer la fecha de registro
            registro.setFechaRegistro(LocalDateTime.now());
            System.out.println("DEBUG DAO: Fecha establecida, guardando registro: " + registro.toString());
            
            session.save(registro);
            System.out.println("DEBUG DAO: Registro guardado, commiteando transacción...");
            
            transaction.commit();
            System.out.println("DEBUG DAO: Transacción commiteada exitosamente");
            return true;
            
        } catch (Exception e) {
            System.err.println("ERROR DAO insertarRegistro: " + e.getMessage());
            e.printStackTrace();
            if (transaction != null) {
                try {
                    System.out.println("DEBUG DAO: Rollback de transacción...");
                    transaction.rollback();
                } catch (Exception rollbackEx) {
                    System.err.println("ERROR al hacer rollback: " + rollbackEx.getMessage());
                }
            }
            throw new DAOException("Error al insertar el registro: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
                System.out.println("DEBUG DAO: Sesión cerrada");
            }
        }
    }
    
    /**
     * Busca un registro por su número
     */
    public Registros buscarRegistroPorNumero(String numeroRegistro) throws DAOException {
        Session session = null;
        Registros registro = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            
            // Usar HQL para obtener el registro con la entidad
            Query<Registros> query = session.createQuery(
                "FROM Registros r WHERE r.numeroRegistro = :numero", Registros.class);
            query.setParameter("numero", numeroRegistro);
            
            registro = query.uniqueResult();
            
            // Inicializar la entidad lazy-loaded
            if (registro != null && registro.getEntidad() != null) {
                registro.getEntidad().getNombreEntidad();
            }
            
        } catch (Exception e) {
            throw new DAOException("Error al buscar el registro: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
        
        return registro;
    }
    
    /**
     * Verifica si existe un registro con el número dado
     */
    public boolean existeRegistro(String numeroRegistro) throws DAOException {
        Session session = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            
            Query<Long> query = session.createQuery(
                "SELECT COUNT(r) FROM Registros r WHERE r.numeroRegistro = :numero", Long.class);
            query.setParameter("numero", numeroRegistro);
            
            Long count = query.uniqueResult();
            return count != null && count > 0;
            
        } catch (Exception e) {
            throw new DAOException("Error al verificar el registro: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
    
    /**
     * Genera un nuevo número de registro único
     */
    public String generarNumeroRegistro() throws DAOException {
        Session session = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            
            // Obtener el último número de registro
            Query<String> query = session.createQuery(
                "SELECT r.numeroRegistro FROM Registros r WHERE r.numeroRegistro LIKE 'REG_%' " +
                "ORDER BY r.numeroRegistro DESC", String.class);
            query.setMaxResults(1);
            
            String ultimoRegistro = query.uniqueResult();
            
            int siguiente = 1;
            if (ultimoRegistro != null && ultimoRegistro.startsWith("REG_")) {
                try {
                    String numeroStr = ultimoRegistro.substring(4);
                    siguiente = Integer.parseInt(numeroStr) + 1;
                } catch (NumberFormatException e) {
                    // Si hay error, empezar desde 1
                }
            }
            
            return String.format("REG_%08d", siguiente);
            
        } catch (Exception e) {
            throw new DAOException("Error al generar número de registro: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
}
