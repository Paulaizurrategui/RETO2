package com.sedeelectronica.servlet;

import com.sedeelectronica.exception.LNException;
import com.sedeelectronica.exception.ValidacionException;
import com.sedeelectronica.ln.RegistrosLN;
import com.sedeelectronica.model.Entidades;
import com.sedeelectronica.model.Mensaje;
import com.sedeelectronica.model.Registros;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Servlet controlador para gestionar registros con manejo de excepciones
 */
@WebServlet(name = "ServletRegistro", urlPatterns = {"/ServletRegistro"})
public class ServletRegistro extends HttpServlet {
    
    private static final Logger LOGGER = Logger.getLogger(ServletRegistro.class.getName());
    private RegistrosLN registrosLN;
    
    @Override
    public void init() throws ServletException {
        super.init();
        registrosLN = new RegistrosLN();
        LOGGER.info("ServletRegistro inicializado correctamente");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String accion = request.getParameter("accion");
        
        if (accion == null || accion.isEmpty()) {
            // Si no hay acción, redirigir al index
            response.sendRedirect("index.jsp");
            return;
        }
        
        try {
            switch (accion) {
                case "registro":
                    mostrarFormularioRegistro(request, response);
                    break;
                case "buscar":
                    mostrarFormularioBusqueda(request, response);
                    break;
                case "consultar":
                    consultarRegistro(request, response);
                    break;
                default:
                    response.sendRedirect("index.jsp");
                    break;
            }
        } catch (LNException e) {
            LOGGER.log(Level.SEVERE, "Error en la lógica de negocio", e);
            manejarError(request, response, "Error en la lógica de negocio: " + e.getMessage());
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error inesperado en doGet", e);
            manejarError(request, response, "Error al procesar la solicitud: " + e.getMessage());
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        String accion = request.getParameter("accion");
        
        try {
            if ("grabar".equals(accion)) {
                grabarRegistro(request, response);
            } else {
                doGet(request, response);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error inesperado en doPost", e);
            manejarError(request, response, "Error al procesar la solicitud: " + e.getMessage());
        }
    }
    
    /**
     * Muestra el formulario de registro
     */
    private void mostrarFormularioRegistro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, LNException {
        
        try {
            List<Entidades> entidades = registrosLN.obtenerEntidades();
            request.setAttribute("entidades", entidades);
            request.getRequestDispatcher("/Registro.jsp").forward(request, response);
        } catch (LNException e) {
            LOGGER.log(Level.SEVERE, "Error al obtener entidades", e);
            throw e;
        }
    }
    
    /**
     * Graba un nuevo registro
     */
    private void grabarRegistro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Obtener datos del formulario
        String dni = request.getParameter("dni");
        String nombre = request.getParameter("nombre");
        String apellidos = request.getParameter("apellidos");
        String tramite = request.getParameter("tramite");
        String idEntidadStr = request.getParameter("entidad");
        
        // Validar que todos los campos estén presentes
        if (dni == null || dni.trim().isEmpty() ||
            nombre == null || nombre.trim().isEmpty() ||
            apellidos == null || apellidos.trim().isEmpty() ||
            tramite == null || tramite.trim().isEmpty() ||
            idEntidadStr == null || idEntidadStr.trim().isEmpty()) {
            
            Mensaje mensaje = new Mensaje(false, 
                "No se ha registrado el trámite. Error al realizar la grabación.",
                "Todos los campos son obligatorios.");
            request.setAttribute("mensaje", mensaje);
            request.getRequestDispatcher("/Mensaje.jsp").forward(request, response);
            return;
        }
        
        try {
            int idEntidad = Integer.parseInt(idEntidadStr);
            
            // Crear objeto registro
            Registros registro = new Registros();
            registro.setDniSolicitante(dni.trim());
            registro.setNombreSolicitante(nombre.trim());
            registro.setApellidosSolicitante(apellidos.trim());
            registro.setTramite(tramite.trim());
            registro.setIdEntidad(idEntidad);
            
            // Dar de alta el registro
            String numeroRegistro = registrosLN.altaRegistro(registro);
            
            // Buscar el registro completo para obtener la fecha
            Registros registroCompleto = registrosLN.buscarRegistro(numeroRegistro);
            
            // Preparar mensaje de éxito
            Mensaje mensaje = new Mensaje(true, 
                "La grabación se ha realizado correctamente en el registro. Guarde el siguiente número de registro:",
                "Número registro: " + numeroRegistro);
            mensaje.setNumeroRegistro(numeroRegistro);
            
            if (registroCompleto != null && registroCompleto.getFechaRegistro() != null) {
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("'Mon' MMM dd HH:mm:ss 'CET' yyyy");
                mensaje.setFechaRegistro(registroCompleto.getFechaRegistro().format(formatter));
            }
            
            request.setAttribute("mensaje", mensaje);
            request.getRequestDispatcher("/Mensaje.jsp").forward(request, response);
            
            LOGGER.info("Registro grabado exitosamente: " + numeroRegistro);
            
        } catch (ValidacionException e) {
            LOGGER.log(Level.WARNING, "Error de validación", e);
            Mensaje mensaje = new Mensaje(false,
                "No se ha registrado el trámite. Error al realizar la grabación.",
                e.getMessage());
            request.setAttribute("mensaje", mensaje);
            request.getRequestDispatcher("/Mensaje.jsp").forward(request, response);
            
        } catch (LNException e) {
            LOGGER.log(Level.SEVERE, "Error en la lógica de negocio al grabar", e);
            Mensaje mensaje = new Mensaje(false,
                "No se ha registrado el trámite. Error al realizar la grabación.",
                "Error en el sistema. Por favor, inténtelo de nuevo más tarde.");
            request.setAttribute("mensaje", mensaje);
            request.getRequestDispatcher("/Mensaje.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            LOGGER.log(Level.WARNING, "Error al parsear ID de entidad", e);
            Mensaje mensaje = new Mensaje(false,
                "No se ha registrado el trámite. Error al realizar la grabación.",
                "La entidad seleccionada no es válida.");
            request.setAttribute("mensaje", mensaje);
            request.getRequestDispatcher("/Mensaje.jsp").forward(request, response);
            
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error inesperado al grabar registro", e);
            Mensaje mensaje = new Mensaje(false,
                "No se ha registrado el trámite. Error al realizar la grabación.",
                "Error inesperado. Por favor, contacte al administrador.");
            request.setAttribute("mensaje", mensaje);
            request.getRequestDispatcher("/Mensaje.jsp").forward(request, response);
        }
    }
    
    /**
     * Muestra el formulario de búsqueda
     */
    private void mostrarFormularioBusqueda(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher("/Buscar.jsp").forward(request, response);
    }
    
    /**
     * Consulta un registro por su número
     */
    private void consultarRegistro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String numeroRegistro = request.getParameter("numeroRegistro");
        
        if (numeroRegistro == null || numeroRegistro.trim().isEmpty()) {
            request.setAttribute("error", "Debe introducir un número de registro");
            request.getRequestDispatcher("/Buscar.jsp").forward(request, response);
            return;
        }
        
        try {
            Registros registro = registrosLN.buscarRegistro(numeroRegistro.trim());
            
            if (registro != null) {
                request.setAttribute("registro", registro);
                request.getRequestDispatcher("/Consultar.jsp").forward(request, response);
                LOGGER.info("Registro consultado: " + numeroRegistro);
            } else {
                request.setAttribute("numeroRegistro", numeroRegistro);
                request.setAttribute("noExiste", true);
                request.getRequestDispatcher("/Consultar.jsp").forward(request, response);
                LOGGER.info("Registro no encontrado: " + numeroRegistro);
            }
            
        } catch (ValidacionException e) {
            LOGGER.log(Level.WARNING, "Error de validación en consulta", e);
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("/Buscar.jsp").forward(request, response);
            
        } catch (LNException e) {
            LOGGER.log(Level.SEVERE, "Error al consultar registro", e);
            manejarError(request, response, "Error al consultar el registro: " + e.getMessage());
        }
    }
    
    /**
     * Maneja los errores redirigiendo a la página de error
     */
    private void manejarError(HttpServletRequest request, HttpServletResponse response, String mensajeError)
            throws ServletException, IOException {
        
        request.setAttribute("error", mensajeError);
        request.getRequestDispatcher("/error.jsp").forward(request, response);
    }
    
    @Override
    public void destroy() {
        super.destroy();
        LOGGER.info("ServletRegistro destruido");
    }
}
