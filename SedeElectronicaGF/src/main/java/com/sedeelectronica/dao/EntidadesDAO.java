package com.sedeelectronica.dao;

import com.sedeelectronica.exception.DAOException;
import com.sedeelectronica.model.Entidades;
import com.sedeelectronica.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO con Hibernate para gestionar las entidades administrativas
 */
public class EntidadesDAO {
    
    /**
     * Obtiene todas las entidades administrativas
     */
    public List<Entidades> obtenerTodasEntidades() throws DAOException {
        Session session = null;
        List<Entidades> entidades = new ArrayList<>();
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            
            Query<Entidades> query = session.createQuery(
                "FROM Entidades e ORDER BY e.nombreEntidad", Entidades.class);
            entidades = query.list();
            
        } catch (Exception e) {
            throw new DAOException("Error al obtener las entidades: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
        
        return entidades;
    }
    
    /**
     * Obtiene una entidad por su ID
     */
    public Entidades obtenerEntidadPorId(int idEntidad) throws DAOException {
        Session session = null;
        Entidades entidad = null;
        
        try {
            System.out.println("DEBUG DAO: Obteniendo entidad con ID: " + idEntidad);
            session = HibernateUtil.getSessionFactory().openSession();
            entidad = session.get(Entidades.class, idEntidad);
            System.out.println("DEBUG DAO: Entidad obtenida: " + (entidad != null ? entidad.toString() : "null"));
            
        } catch (Exception e) {
            System.err.println("ERROR DAO obtenerEntidadPorId: " + e.getMessage());
            e.printStackTrace();
            throw new DAOException("Error al obtener la entidad: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
        
        return entidad;
    }
    
    /**
     * Guarda una nueva entidad
     */
    public void guardarEntidad(Entidades entidad) throws DAOException {
        Session session = null;
        Transaction transaction = null;
        
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            transaction = session.beginTransaction();
            
            session.save(entidad);
            
            transaction.commit();
            
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            throw new DAOException("Error al guardar la entidad: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
}
