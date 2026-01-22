# Sede Electrónica GF

Aplicación web Java EE para gestionar registros de trámites administrativos educativos.

## Descripción

SEDE ELECTRÓNICA GF es una aplicación que permite dar de alta y consultar registros que cualquier miembro de la comunidad educativa necesite registrar en las distintas entidades administrativas relacionadas con educación.

## Características

- **Alta de registros**: Permite dar de alta nuevos trámites administrativos con toda la información del solicitante
- **Consulta de registros**: Permite buscar y consultar registros existentes por número de registro
- **Validación de datos**: Todos los campos son obligatorios para garantizar la integridad de la información
- **Arquitectura MVC**: Implementada siguiendo el patrón Modelo-Vista-Controlador

## Tecnologías Utilizadas

- Java 11
- Java EE (Servlets, JSP, JSTL)
- **Hibernate 5.6.15 (Nativo)** - ORM para persistencia
- MySQL 8.0
- Maven
- Apache Tomcat 9.x o superior
- C3P0 - Pool de conexiones

## Estructura del Proyecto

```
SedeElectronicaGF/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── sedeelectronica/
│       │           ├── dao/
│       │           │   ├── EntidadesDAO.java
│       │           │   └── RegistrosDAO.java
│       │           ├── exception/
│       │           │   ├── DAOException.java
│       │           │   ├── LNException.java
│       │           │   └── ValidacionException.java
│       │           ├── listener/
│       │           │   └── HibernateListener.java
│       │           ├── ln/
│       │           │   └── RegistrosLN.java
│       │           ├── model/
│       │           │   ├── Entidades.java (POJO con anotaciones JPA)
│       │           │   ├── Mensaje.java
│       │           │   └── Registros.java (POJO con anotaciones JPA)
│       │           ├── servlet/
│       │           │   └── ServletRegistro.java
│       │           └── util/
│       │               └── HibernateUtil.java
│       ├── resources/
│       │   ├── hibernate.cfg.xml
│       │   └── log4j.properties
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           ├── Buscar.jsp
│           ├── Consultar.jsp
│           ├── Mensaje.jsp
│           ├── Registro.jsp
│           ├── error.jsp
│           └── index.jsp
├── database/
│   └── schema.sql
└── pom.xml
```

## Flujo de la Aplicación (MVC)

```
Registro.jsp → ServletRegistro.java → RegistrosLN.java → RegistrosDAO.java → Entidades.java
     ↓
Buscar.jsp → ServletRegistro.java → RegistrosLN.java → RegistrosDAO.java → Registros.java
     ↓
Consultar.jsp

Mensaje.java ← ServletRegistro.java (manejo de resultados)
```

## Instalación y Configuración

### 1. Prerequisitos

- JDK 11 o superior
- Apache Tomcat 9.x o superior
- MySQL 8.0 o superior
- Maven 3.6 o superior

### 2. Configuración de la Base de Datos

1. Crear la base de datos ejecutando el script SQL:

```bash
mysql -u root -p < database/schema.sql
```

2. La configuración de Hibernate está en `src/main/resources/hibernate.cfg.xml`:

```xml
<property name="hibernate.connection.url">jdbc:mysql://localhost:3306/sede</property>
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password"></property>
```

**Nota:** Ajusta las credenciales según tu configuración de MySQL.

### 3. Compilación y Despliegue

1. Compilar el proyecto con Maven:

```bash
mvn clean package
```

2. Desplegar el archivo WAR generado en Tomcat:
   - Copiar `target/SedeElectronicaGF.war` al directorio `webapps` de Tomcat
   - O usar el gestor de aplicaciones de Tomcat

3. Acceder a la aplicación:

```
http://localhost:8080/SedeElectronicaGF/
```

## Uso de la Aplicación

### Dar de Alta un Registro

1. Acceder a la página principal
2. Hacer clic en "Nuevo Registro"
3. Completar todos los campos obligatorios:
   - DNI del solicitante
   - Nombre del solicitante
   - Apellidos del solicitante
   - Trámite
   - Entidad
4. Hacer clic en "Grabar"
5. El sistema generará automáticamente un número de registro y mostrará un mensaje de confirmación

### Consultar un Registro

1. Acceder a la página principal
2. Hacer clic en "Consultar Registro"
3. Introducir el número de registro a buscar
4. Hacer clic en "Buscar"
5. Si existe, se mostrarán todos los datos del registro (campos deshabilitados)
6. Si no existe, se mostrará un mensaje indicándolo

## Entidades Administrativas Disponibles

- INSPECCIÓN EDUCATIVA INFANTIL
- INSPECCIÓN EDUCATIVA PRIMARIA
- INSPECCIÓN EDUCATIVA SECUNDARIA
- INSPECCIÓN EDUCATIVA BACHILLERATO
- INSPECCIÓN EDUCATIVA FP
- CONSEJERÍA EDUCACIÓN
- MINISTERIO DE EDUCACIÓN Y CIENCIA

## Autor

Trabajo de Acceso a Datos - 2º DAM

## Arquitectura y Cumplimiento de Requisitos

### 1. Patrón MVC con JEE y Hibernate Nativo ✅

**Modelo (POJOs con Hibernate):**
- `Entidades.java` - POJO con anotaciones `@Entity`, `@Table`, `@Id`
- `Registros.java` - POJO con anotaciones JPA y relación `@ManyToOne`

**Vista (JSP):**
- `Registro.jsp` - Formulario de alta
- `Buscar.jsp` - Formulario de búsqueda
- `Consultar.jsp` - Visualización de datos
- `Mensaje.jsp` - Mensajes de confirmación/error

**Controlador:**
- `ServletRegistro.java` - Controlador principal con todas las acciones

### 2. Tratamiento de Excepciones ✅

**Excepciones personalizadas:**
- `DAOException` - Errores en capa de acceso a datos
- `LNException` - Errores en lógica de negocio
- `ValidacionException` - Errores de validación

**Niveles de manejo:**
- DAO: Captura excepciones de Hibernate y lanza DAOException
- LN: Valida datos y maneja excepciones DAO
- Servlet: Maneja todas las excepciones y redirige apropiadamente
- Logger: Registro de todas las excepciones con niveles (WARNING, SEVERE)

### 3. Sin Errores Lógicos ni de Compilación ✅

- Código compilable al 100%
- Lógica de negocio implementada correctamente
- Flujo MVC respetado en todas las operaciones
- Validaciones en todas las capas

### 4. Configuración Hibernate ✅

**Archivo:** `hibernate.cfg.xml`
- Configuración de conexión MySQL
- Pool de conexiones C3P0
- Dialecto MySQL8
- Mapeo de entidades
- Propiedades de optimización

### 5. Generación de POJOs ✅

**POJOs anotados con JPA/Hibernate:**
- `@Entity` - Marca las clases como entidades
- `@Table` - Mapea a tablas específicas
- `@Id` - Define claves primarias
- `@GeneratedValue` - Auto-incremento
- `@Column` - Mapeo de columnas con restricciones
- `@ManyToOne` - Relación entre Registros y Entidades
- `@Transient` - Campos no persistentes

### 6. Acceso a Base de Datos con Hibernate ✅

**Operaciones implementadas:**
- CRUD completo usando Session de Hibernate
- HQL (Hibernate Query Language) para consultas
- Transacciones manejadas correctamente (commit/rollback)
- Gestión de sesiones con apertura y cierre apropiados
- Lazy loading manejado correctamente
- HibernateUtil como Singleton para SessionFactory

## Características Técnicas

- 🔒 **Validación obligatoria** de todos los campos
- 🔢 **Generación automática** de números de registro
- 📅 **Registro automático** de fecha y hora
- 🔍 **Búsqueda eficiente** con HQL
- ⚠️ **Manejo robusto de excepciones** en 3 capas
- 🗄️ **Hibernate Nativo** con POJOs anotados
- 🔗 **Pool de conexiones C3P0**
- 📝 **Logging completo** de operaciones

## Licencia

Proyecto educativo
