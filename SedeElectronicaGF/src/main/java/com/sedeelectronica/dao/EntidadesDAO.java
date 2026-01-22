package com.sedeelectronica.dao;

import com.sedeelectronica.exception.DAOException;
import com.sedeelectronica.model.Entidades;
import com.sedeelectronica.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import java.util.List;

/**
 * DAO con Hibernate para gestionar las entidades administrativas educativas.
 */
public class EntidadesDAO {

    /**
     * Obtiene la lista de todas las entidades
     */
    public List<Entidades> obtenerTodasEntidades() throws DAOException {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            Query<Entidades> query = session.createQuery("FROM Entidades e ORDER BY e.nombreEntidad", Entidades.class);
            return query.list();
        } catch (Exception e) {
            throw new DAOException("Error al obtener las entidades: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }

    /**
     * Obtiene una entidad por su ID
     */
    public Entidades obtenerEntidadPorId(int idEntidad) throws DAOException {
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            return session.get(Entidades.class, idEntidad);
        } catch (Exception e) {
            throw new DAOException("Error al obtener la entidad por ID: " + e.getMessage(), e);
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
}