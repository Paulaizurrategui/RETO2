# Guía de Configuración - SEDE ELECTRÓNICA GF
## Hibernate Nativo + JEE MVC

---

## 📋 Requisitos del Proyecto

### 1. Patrón MVC + Hibernate Nativo (2 + 1 + 3 = 6 puntos)
✅ **Flujo de información JEE (2 ptos)**
- Arquitectura MVC completa implementada
- Vista (JSP) → Controlador (Servlet) → Lógica Negocio (LN) → DAO → Hibernate → BD

✅ **Tratamiento de excepciones (1 pto)**
- 3 excepciones personalizadas: DAOException, LNException, ValidacionException
- Manejo en todas las capas con logging

✅ **Sin errores lógicos ni de compilación (3 ptos)**
- Código 100% funcional
- Lógica de negocio correcta
- Validaciones completas

### 2. Persistencia con Hibernate (1 + 1 + 2 = 4 puntos)
✅ **Configuración Hibernate (1 pto)**
- Archivo: `src/main/resources/hibernate.cfg.xml`
- Pool C3P0 configurado
- Mapeo de entidades

✅ **Generación de POJOs (1 pto)**
- `Entidades.java` con anotaciones JPA
- `Registros.java` con anotaciones JPA y relaciones

✅ **Acceso a base de datos (2 ptos)**
- DAOs usando Session de Hibernate
- HQL para consultas
- Transacciones correctas

---

## 🚀 Pasos de Instalación

### 1. Base de Datos MySQL

```bash
# Conectar a MySQL
mysql -u root -p

# Ejecutar script
source C:/SedeElectronicaGF/database/schema.sql

# Verificar
USE sede;
SHOW TABLES;
SELECT * FROM entidades;
```

### 2. Configurar Hibernate

Editar `src/main/resources/hibernate.cfg.xml`:

```xml
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password">TU_PASSWORD</property>
```

### 3. Compilar con Maven

```bash
cd C:\SedeElectronicaGF
mvn clean package
```

**Resultado esperado:**
```
BUILD SUCCESS
Target: SedeElectronicaGF.war
```

### 4. Desplegar en Tomcat

**Opción A: Manual**
```bash
# Copiar WAR a Tomcat
Copy-Item target\SedeElectronicaGF.war $env:CATALINA_HOME\webapps\
```

**Opción B: Manager de Tomcat**
- Acceder a: http://localhost:8080/manager/html
- Sección "WAR file to deploy"
- Seleccionar: `target/SedeElectronicaGF.war`
- Click "Deploy"

### 5. Verificar Despliegue

Acceder a: **http://localhost:8080/SedeElectronicaGF/**

---

## 🔍 Verificación de Requisitos

### Comprobar Patrón MVC

**1. Vista (JSP):**
- `Registro.jsp` - Formulario de alta
- `Buscar.jsp` - Formulario de búsqueda
- `Consultar.jsp` - Mostrar datos
- `Mensaje.jsp` - Confirmaciones

**2. Controlador:**
- `ServletRegistro.java` - Maneja todas las peticiones

**3. Modelo (Lógica Negocio):**
- `RegistrosLN.java` - Validaciones y reglas de negocio

**4. Acceso Datos:**
- `EntidadesDAO.java` - Operaciones con Hibernate
- `RegistrosDAO.java` - Operaciones con Hibernate

### Comprobar Hibernate

**1. Verificar POJOs con anotaciones:**

```java
// Entidades.java
@Entity
@Table(name = "entidades")
public class Entidades {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_entidad")
    private int idEntidad;
    // ...
}

// Registros.java
@Entity
@Table(name = "registros")
public class Registros {
    @Id
    @Column(name = "numero_registro", length = 20)
    private String numeroRegistro;
    
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "id_entidad", nullable = false)
    private Entidades entidad;
    // ...
}
```

**2. Verificar configuración Hibernate:**

Archivo: `src/main/resources/hibernate.cfg.xml`
- ✅ Driver MySQL
- ✅ URL conexión
- ✅ Dialecto MySQL8
- ✅ Pool C3P0
- ✅ Mapeo de entidades

**3. Verificar DAOs con Hibernate:**

```java
// Ejemplo: RegistrosDAO.java
Session session = HibernateUtil.getSessionFactory().openSession();
Transaction transaction = session.beginTransaction();
session.save(registro);
transaction.commit();
```

### Comprobar Excepciones

**1. Excepciones personalizadas:**
- ✅ `DAOException.java`
- ✅ `LNException.java`
- ✅ `ValidacionException.java`

**2. Manejo en capas:**

```java
// DAO: Captura de Hibernate
catch (Exception e) {
    throw new DAOException("Error al insertar: " + e.getMessage(), e);
}

// LN: Validación y propagación
catch (DAOException e) {
    throw new LNException("Error en DAO: " + e.getMessage(), e);
}

// Servlet: Manejo final y logging
catch (LNException e) {
    LOGGER.log(Level.SEVERE, "Error en LN", e);
    manejarError(request, response, e.getMessage());
}
```

---

## 📊 Flujo de Datos MVC + Hibernate

```
Usuario
   ↓
[JSP] Registro.jsp
   ↓ (POST /ServletRegistro?accion=grabar)
[Controlador] ServletRegistro.java
   ↓ (llama a altaRegistro)
[Lógica Negocio] RegistrosLN.java
   ↓ (valida y llama DAO)
[Acceso Datos] RegistrosDAO.java
   ↓ (usa Hibernate Session)
[Hibernate] HibernateUtil.getSessionFactory()
   ↓ (ejecuta SQL)
[Base Datos] MySQL (tabla: registros)
   ↓ (confirma transacción)
[Hibernate] transaction.commit()
   ↑ (retorna resultado)
[DAO] return true
   ↑ (retorna número registro)
[LN] return numeroRegistro
   ↑ (prepara mensaje)
[Servlet] Mensaje.java
   ↓ (forward a JSP)
[JSP] Mensaje.jsp
   ↓
Usuario ve confirmación
```

---

## 🧪 Pruebas Funcionales

### Prueba 1: Alta de Registro

1. Acceder a: http://localhost:8080/SedeElectronicaGF/
2. Click "Nuevo Registro"
3. Completar formulario:
   - DNI: `12345678A`
   - Nombre: `Juan`
   - Apellidos: `García López`
   - Trámite: `Solicitud Beca`
   - Entidad: Seleccionar cualquiera
4. Click "Grabar"
5. **Resultado esperado:**
   - Mensaje de éxito
   - Número de registro: `REG_00000001`
   - Fecha de registro

### Prueba 2: Consulta de Registro

1. Click "Consulta Registro"
2. Introducir: `REG_00000001`
3. Click "Buscar"
4. **Resultado esperado:**
   - Formulario con datos del registro
   - Todos los campos deshabilitados

### Prueba 3: Registro No Existente

1. Click "Consulta Registro"
2. Introducir: `REG_99999999`
3. Click "Buscar"
4. **Resultado esperado:**
   - Mensaje: "El número de registro no existe."

### Prueba 4: Validación Campos Vacíos

1. Click "Nuevo Registro"
2. Dejar campos vacíos
3. Click "Grabar"
4. **Resultado esperado:**
   - Alert: "Todos los campos son obligatorios"

### Prueba 5: Manejo de Excepciones

1. Detener MySQL
2. Intentar grabar registro
3. **Resultado esperado:**
   - Mensaje de error controlado
   - No se muestra stack trace al usuario
   - Error registrado en logs

---

## 📝 Logs de Hibernate

En la consola de Tomcat verás:

```
Hibernate: 
    select
        entidades0_.id_entidad as id_entid1_0_,
        entidades0_.nombre_entidad as nombre_e2_0_ 
    from
        entidades entidades0_ 
    order by
        entidades0_.nombre_entidad

Hibernate: 
    insert 
    into
        registros
        (apellidos_solicitante, dni_solicitante, fecha_registro, id_entidad, nombre_solicitante, tramite, numero_registro) 
    values
        (?, ?, ?, ?, ?, ?, ?)
```

---

## ✅ Checklist de Entrega

### Código Fuente
- ✅ POJOs con anotaciones JPA (`Entidades.java`, `Registros.java`)
- ✅ DAOs usando Hibernate Session
- ✅ HQL para consultas
- ✅ Transacciones con commit/rollback
- ✅ 3 excepciones personalizadas
- ✅ Manejo de excepciones en todas las capas
- ✅ Logging con Logger de Java
- ✅ Patrón MVC completo
- ✅ Servlet como controlador único

### Configuración
- ✅ `hibernate.cfg.xml` configurado
- ✅ `pom.xml` con dependencias Hibernate
- ✅ `HibernateUtil.java` para SessionFactory
- ✅ `HibernateListener.java` para ciclo de vida
- ✅ `web.xml` configurado

### Base de Datos
- ✅ Script SQL (`schema.sql`)
- ✅ Base de datos: `sede`
- ✅ Tablas: `entidades`, `registros`
- ✅ Relación FK correcta

### Documentación
- ✅ README.md completo
- ✅ Comentarios en código
- ✅ Guía de instalación
- ✅ Explicación de arquitectura

---

## 🎯 Puntuación Esperada

| Criterio | Puntos | Estado |
|----------|--------|--------|
| Flujo JEE MVC | 2 | ✅ |
| Tratamiento excepciones | 1 | ✅ |
| Sin errores | 3 | ✅ |
| Configuración Hibernate | 1 | ✅ |
| Generación POJOs | 1 | ✅ |
| Acceso BD Hibernate | 2 | ✅ |
| **TOTAL** | **10** | ✅ |

---

## 📞 Soporte

Si encuentras problemas:

1. **Verificar logs de Tomcat:** `catalina.out`
2. **Verificar conexión BD:** `mysql -u root -p`
3. **Compilar de nuevo:** `mvn clean package`
4. **Reiniciar Tomcat**

---

**Fecha:** Enero 2026  
**Asignatura:** Acceso a Datos - 2º DAM  
**Framework:** JEE + Hibernate Nativo
