package com.sedeelectronica.listener;

import com.sedeelectronica.util.HibernateUtil;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import java.util.logging.Logger;

/**
 * Listener para inicializar y cerrar Hibernate al arrancar/parar la aplicación
 */
@WebListener
public class HibernateListener implements ServletContextListener {
    
    private static final Logger LOGGER = Logger.getLogger(HibernateListener.class.getName());
    
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        LOGGER.info("Inicializando Hibernate SessionFactory...");
        try {
            // Forzar la inicialización de la SessionFactory
            HibernateUtil.getSessionFactory();
            LOGGER.info("Hibernate SessionFactory inicializada correctamente");
        } catch (Exception e) {
            LOGGER.severe("Error al inicializar Hibernate: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        LOGGER.info("Cerrando Hibernate SessionFactory...");
        try {
            HibernateUtil.shutdown();
            LOGGER.info("Hibernate SessionFactory cerrada correctamente");
        } catch (Exception e) {
            LOGGER.severe("Error al cerrar Hibernate: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
