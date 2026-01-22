# 🗄️ GUÍA: CREAR BASE DE DATOS EN phpMyAdmin
## SEDE ELECTRÓNICA GF

---

## 📋 Requisitos Previos

- XAMPP, WAMP, MAMP o cualquier servidor con phpMyAdmin instalado
- Apache y MySQL ejecutándose

---

## 🚀 MÉTODO 1: Importar Script SQL (Recomendado)

### Paso 1: Acceder a phpMyAdmin

1. Iniciar XAMPP/WAMP (Apache + MySQL)
2. Abrir navegador y acceder a:
   ```
   http://localhost/phpmyadmin
   ```

### Paso 2: Importar el Script

1. **En phpMyAdmin**, click en la pestaña **"SQL"** (arriba)
2. Abrir el archivo: `database/schema_phpmyadmin.sql`
3. **Copiar TODO el contenido** del archivo
4. **Pegar** en el área de texto de phpMyAdmin
5. Click en el botón **"Continuar"** o **"Go"** (abajo a la derecha)

### Paso 3: Verificar

1. En el panel izquierdo, deberías ver la base de datos **`sede`**
2. Click en `sede` para expandir
3. Deberías ver 2 tablas:
   - ✅ `entidades` (7 registros)
   - ✅ `registros` (0 registros inicialmente)

---

## 🔧 MÉTODO 2: Crear Manualmente (Paso a Paso)

### Paso 1: Crear la Base de Datos

1. En phpMyAdmin, click en **"Nueva"** o **"New"** (panel izquierdo)
2. Nombre de la base de datos: **`sede`**
3. Cotejamiento: **`utf8mb4_spanish_ci`**
4. Click **"Crear"**

### Paso 2: Crear Tabla `entidades`

1. Seleccionar la base de datos **`sede`** (panel izquierdo)
2. Click en **"SQL"** (arriba)
3. Ejecutar este código:

```sql
CREATE TABLE `entidades` (
  `id_entidad` INT(11) NOT NULL AUTO_INCREMENT,
  `nombre_entidad` VARCHAR(200) NOT NULL,
  PRIMARY KEY (`id_entidad`),
  UNIQUE KEY `uk_nombre_entidad` (`nombre_entidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
```

### Paso 3: Insertar Datos en `entidades`

1. En la pestaña **"SQL"**, ejecutar:

```sql
INSERT INTO `entidades` (`nombre_entidad`) VALUES
('INSPECCIÓN EDUCATIVA INFANTIL'),
('INSPECCIÓN EDUCATIVA PRIMARIA'),
('INSPECCIÓN EDUCATIVA SECUNDARIA'),
('INSPECCIÓN EDUCATIVA BACHILLERATO'),
('INSPECCIÓN EDUCATIVA FP'),
('CONSEJERÍA EDUCACIÓN'),
('MINISTERIO DE EDUCACIÓN Y CIENCIA');
```

### Paso 4: Crear Tabla `registros`

1. En la pestaña **"SQL"**, ejecutar:

```sql
CREATE TABLE `registros` (
  `numero_registro` VARCHAR(20) NOT NULL,
  `dni_solicitante` VARCHAR(10) NOT NULL,
  `nombre_solicitante` VARCHAR(100) NOT NULL,
  `apellidos_solicitante` VARCHAR(200) NOT NULL,
  `tramite` VARCHAR(200) NOT NULL,
  `id_entidad` INT(11) NOT NULL,
  `fecha_registro` DATETIME NOT NULL,
  PRIMARY KEY (`numero_registro`),
  KEY `idx_dni` (`dni_solicitante`),
  KEY `idx_fecha` (`fecha_registro`),
  KEY `fk_entidad` (`id_entidad`),
  CONSTRAINT `fk_registros_entidades` FOREIGN KEY (`id_entidad`) 
    REFERENCES `entidades` (`id_entidad`) 
    ON DELETE RESTRICT 
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
```

---

## 🔍 Verificación de la Instalación

### 1. Verificar Tablas

En phpMyAdmin, selecciona la base de datos `sede` y verifica:

**Tabla `entidades`:**
- Columnas: `id_entidad`, `nombre_entidad`
- Registros: 7 entidades

**Tabla `registros`:**
- Columnas: `numero_registro`, `dni_solicitante`, `nombre_solicitante`, `apellidos_solicitante`, `tramite`, `id_entidad`, `fecha_registro`
- Registros: 0 (vacía inicialmente)

### 2. Verificar Relación (Foreign Key)

1. Click en tabla **`registros`**
2. Click en pestaña **"Estructura"** o **"Structure"**
3. Buscar **"Relaciones"** o **"Relations"**
4. Deberías ver:
   - `id_entidad` → `entidades.id_entidad`

### 3. Consultas de Prueba

Ejecuta estas consultas en la pestaña **"SQL"**:

```sql
-- Ver todas las entidades
SELECT * FROM entidades;

-- Ver estructura de registros
SHOW CREATE TABLE registros;

-- Contar entidades
SELECT COUNT(*) as total FROM entidades;
```

**Resultado esperado:**
- Primera consulta: 7 filas
- Tercera consulta: total = 7

---

## ⚙️ Configurar hibernate.cfg.xml

Después de crear la base de datos, asegúrate de que el archivo de configuración de Hibernate tenga los datos correctos:

**Archivo:** `src/main/resources/hibernate.cfg.xml`

```xml
<property name="hibernate.connection.url">jdbc:mysql://localhost:3306/sede</property>
<property name="hibernate.connection.username">root</property>
<property name="hibernate.connection.password"></property>
```

### Si usas contraseña en MySQL:

Si tu MySQL tiene contraseña (por defecto en algunos XAMPP es vacía), modifica:

```xml
<property name="hibernate.connection.password">tu_password_aqui</property>
```

### Puerto diferente:

Si MySQL usa un puerto diferente al 3306:

```xml
<property name="hibernate.connection.url">jdbc:mysql://localhost:3307/sede</property>
```

---

## 📊 Estructura Final de la Base de Datos

```
Base de datos: sede
│
├── Tabla: entidades
│   ├── id_entidad (INT, AUTO_INCREMENT, PRIMARY KEY)
│   └── nombre_entidad (VARCHAR(200), UNIQUE)
│   └── Registros: 7 entidades administrativas
│
└── Tabla: registros
    ├── numero_registro (VARCHAR(20), PRIMARY KEY)
    ├── dni_solicitante (VARCHAR(10))
    ├── nombre_solicitante (VARCHAR(100))
    ├── apellidos_solicitante (VARCHAR(200))
    ├── tramite (VARCHAR(200))
    ├── id_entidad (INT, FOREIGN KEY → entidades.id_entidad)
    └── fecha_registro (DATETIME)
```

---

## 🎯 Datos Insertados en `entidades`

| id_entidad | nombre_entidad                        |
|------------|---------------------------------------|
| 1          | INSPECCIÓN EDUCATIVA INFANTIL         |
| 2          | INSPECCIÓN EDUCATIVA PRIMARIA         |
| 3          | INSPECCIÓN EDUCATIVA SECUNDARIA       |
| 4          | INSPECCIÓN EDUCATIVA BACHILLERATO     |
| 5          | INSPECCIÓN EDUCATIVA FP               |
| 6          | CONSEJERÍA EDUCACIÓN                  |
| 7          | MINISTERIO DE EDUCACIÓN Y CIENCIA     |

---

## ✅ Checklist de Verificación

Antes de ejecutar la aplicación, verifica:

- [ ] Base de datos **`sede`** creada
- [ ] Tabla **`entidades`** existe con 7 registros
- [ ] Tabla **`registros`** existe (vacía)
- [ ] Foreign Key configurada correctamente
- [ ] Cotejamiento: `utf8mb4_spanish_ci`
- [ ] Engine: `InnoDB`
- [ ] `hibernate.cfg.xml` configurado con datos correctos
- [ ] MySQL ejecutándose (XAMPP/WAMP)

---

## 🐛 Solución de Problemas

### Error: "Table doesn't exist"
**Solución:** Verifica que seleccionaste la base de datos `sede` antes de crear las tablas.

### Error: "Cannot add foreign key constraint"
**Solución:** 
1. Elimina la tabla `registros` si existe
2. Asegúrate de que la tabla `entidades` existe PRIMERO
3. Vuelve a crear la tabla `registros`

### Error: "Access denied for user 'root'@'localhost'"
**Solución:** 
1. En phpMyAdmin, ve a **"Usuarios"** o **"Users"**
2. Edita el usuario **`root`**
3. Cambia la contraseña o verifica permisos
4. Actualiza `hibernate.cfg.xml` con la contraseña correcta

### Error: "Communications link failure"
**Solución:**
1. Verifica que MySQL esté ejecutándose en XAMPP/WAMP
2. Verifica el puerto (por defecto 3306)
3. En XAMPP: Click en "Start" junto a MySQL

---

## 🚀 Próximos Pasos

Una vez creada la base de datos:

1. **Compilar el proyecto:**
   ```bash
   mvn clean package
   ```

2. **Desplegar en Tomcat:**
   - Copiar `target/SedeElectronicaGF.war` a `tomcat/webapps/`

3. **Iniciar Tomcat y acceder:**
   ```
   http://localhost:8080/SedeElectronicaGF/
   ```

4. **Probar alta de registro:**
   - Completar formulario
   - Verificar en phpMyAdmin que se insertó en tabla `registros`

---

## 📸 Capturas Útiles

Cuando la aplicación funcione, puedes ver los registros insertados en phpMyAdmin:

1. Seleccionar base de datos **`sede`**
2. Click en tabla **`registros`**
3. Click en pestaña **"Examinar"** o **"Browse"**
4. Verás todos los registros con:
   - Número de registro generado (REG_00000001, etc.)
   - Datos del solicitante
   - Fecha y hora de registro

---

**¡Listo!** Ahora tienes la base de datos configurada para usar con Hibernate en tu aplicación SEDE ELECTRÓNICA GF. 🎉
