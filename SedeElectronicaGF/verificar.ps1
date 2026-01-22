# Script de Verificación - SEDE ELECTRÓNICA GF
# Verifica que la implementación con Hibernate esté completa

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VERIFICACIÓN SEDE ELECTRÓNICA GF" -ForegroundColor Cyan
Write-Host "Hibernate Nativo + JEE MVC" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$baseDir = "C:\SedeElectronicaGF"
$errores = 0
$warnings = 0

# Función para verificar archivo
function Test-Archivo {
    param($ruta, $descripcion)
    if (Test-Path $ruta) {
        Write-Host "[OK] $descripcion" -ForegroundColor Green
        return $true
    } else {
        Write-Host "[ERROR] $descripcion - NO ENCONTRADO" -ForegroundColor Red
        $script:errores++
        return $false
    }
}

# Función para verificar contenido
function Test-Contenido {
    param($ruta, $patron, $descripcion)
    if (Test-Path $ruta) {
        $contenido = Get-Content $ruta -Raw
        if ($contenido -match $patron) {
            Write-Host "[OK] $descripcion" -ForegroundColor Green
            return $true
        } else {
            Write-Host "[WARNING] $descripcion - PATRÓN NO ENCONTRADO" -ForegroundColor Yellow
            $script:warnings++
            return $false
        }
    } else {
        Write-Host "[ERROR] Archivo no existe: $ruta" -ForegroundColor Red
        $script:errores++
        return $false
    }
}

Write-Host "1. VERIFICANDO CONFIGURACIÓN HIBERNATE..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\resources\hibernate.cfg.xml" "hibernate.cfg.xml"
Test-Contenido "$baseDir\src\main\resources\hibernate.cfg.xml" "org.hibernate.dialect.MySQL8Dialect" "Dialecto MySQL8"
Test-Contenido "$baseDir\src\main\resources\hibernate.cfg.xml" "hibernate.c3p0" "Pool C3P0 configurado"
Test-Contenido "$baseDir\src\main\resources\hibernate.cfg.xml" "jdbc:mysql://localhost:3306/sede" "Base de datos 'sede'"
Test-Contenido "$baseDir\src\main\resources\hibernate.cfg.xml" "com.sedeelectronica.model.Entidades" "Mapeo Entidades"
Test-Contenido "$baseDir\src\main\resources\hibernate.cfg.xml" "com.sedeelectronica.model.Registros" "Mapeo Registros"

Write-Host ""
Write-Host "2. VERIFICANDO HIBERNATE UTIL..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\util\HibernateUtil.java" "HibernateUtil.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\util\HibernateUtil.java" "SessionFactory" "SessionFactory"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\util\HibernateUtil.java" "getSessionFactory" "Método getSessionFactory()"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\util\HibernateUtil.java" "shutdown" "Método shutdown()"

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\listener\HibernateListener.java" "HibernateListener.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\listener\HibernateListener.java" "@WebListener" "Anotación @WebListener"

Write-Host ""
Write-Host "3. VERIFICANDO POJOs CON ANOTACIONES JPA..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\model\Entidades.java" "Entidades.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Entidades.java" "@Entity" "Anotación @Entity"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Entidades.java" "@Table" "Anotación @Table"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Entidades.java" "@Id" "Anotación @Id"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Entidades.java" "@GeneratedValue" "Anotación @GeneratedValue"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Entidades.java" "@Column" "Anotación @Column"

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\model\Registros.java" "Registros.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Registros.java" "@Entity" "Anotación @Entity"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Registros.java" "@ManyToOne" "Relación @ManyToOne"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Registros.java" "@JoinColumn" "Anotación @JoinColumn"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\model\Registros.java" "@Transient" "Campos @Transient"

Write-Host ""
Write-Host "4. VERIFICANDO EXCEPCIONES PERSONALIZADAS..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\exception\DAOException.java" "DAOException.java"
Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\exception\LNException.java" "LNException.java"
Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\exception\ValidacionException.java" "ValidacionException.java"

Write-Host ""
Write-Host "5. VERIFICANDO DAOs CON HIBERNATE..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\dao\EntidadesDAO.java" "EntidadesDAO.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\EntidadesDAO.java" "HibernateUtil.getSessionFactory" "Uso de HibernateUtil"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\EntidadesDAO.java" "openSession" "Apertura de Session"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\EntidadesDAO.java" "DAOException" "Lanzamiento DAOException"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\EntidadesDAO.java" "createQuery" "Uso de createQuery (HQL)"

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\dao\RegistrosDAO.java" "RegistrosDAO.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\RegistrosDAO.java" "HibernateUtil.getSessionFactory" "Uso de HibernateUtil"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\RegistrosDAO.java" "Transaction" "Uso de Transaction"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\RegistrosDAO.java" "session.save" "Método session.save()"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\RegistrosDAO.java" "transaction.commit" "Commit de transacción"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\dao\RegistrosDAO.java" "transaction.rollback" "Rollback de transacción"

# Verificar que NO usa JDBC
Write-Host ""
Write-Host "6. VERIFICANDO QUE NO SE USA JDBC..." -ForegroundColor Yellow
Write-Host ""

$usaJDBC = $false
$archivosDAO = Get-ChildItem "$baseDir\src\main\java\com\sedeelectronica\dao\*.java"
foreach ($archivo in $archivosDAO) {
    $contenido = Get-Content $archivo.FullName -Raw
    if ($contenido -match "java.sql.Connection" -or $contenido -match "PreparedStatement" -or $contenido -match "ResultSet") {
        Write-Host "[ERROR] $($archivo.Name) contiene referencias a JDBC" -ForegroundColor Red
        $usaJDBC = $true
        $script:errores++
    }
}
if (-not $usaJDBC) {
    Write-Host "[OK] No se detectaron referencias a JDBC en DAOs" -ForegroundColor Green
}

Write-Host ""
Write-Host "7. VERIFICANDO LÓGICA DE NEGOCIO..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\ln\RegistrosLN.java" "RegistrosLN.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\ln\RegistrosLN.java" "LNException" "Lanzamiento LNException"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\ln\RegistrosLN.java" "ValidacionException" "Lanzamiento ValidacionException"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\ln\RegistrosLN.java" "validarDatos" "Método validarDatos()"

Write-Host ""
Write-Host "8. VERIFICANDO SERVLET..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\java\com\sedeelectronica\servlet\ServletRegistro.java" "ServletRegistro.java"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\servlet\ServletRegistro.java" "Logger" "Uso de Logger"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\servlet\ServletRegistro.java" "LOGGER.log" "Logging implementado"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\servlet\ServletRegistro.java" "catch.*LNException" "Captura LNException"
Test-Contenido "$baseDir\src\main\java\com\sedeelectronica\servlet\ServletRegistro.java" "catch.*ValidacionException" "Captura ValidacionException"

Write-Host ""
Write-Host "9. VERIFICANDO JSPs..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\src\main\webapp\Registro.jsp" "Registro.jsp"
Test-Archivo "$baseDir\src\main\webapp\Buscar.jsp" "Buscar.jsp"
Test-Archivo "$baseDir\src\main\webapp\Consultar.jsp" "Consultar.jsp"
Test-Archivo "$baseDir\src\main\webapp\Mensaje.jsp" "Mensaje.jsp"
Test-Archivo "$baseDir\src\main\webapp\index.jsp" "index.jsp"

Write-Host ""
Write-Host "10. VERIFICANDO DEPENDENCIAS MAVEN..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\pom.xml" "pom.xml"
Test-Contenido "$baseDir\pom.xml" "hibernate-core" "Dependencia Hibernate Core"
Test-Contenido "$baseDir\pom.xml" "hibernate-c3p0" "Dependencia Hibernate C3P0"
Test-Contenido "$baseDir\pom.xml" "mysql-connector-java" "Dependencia MySQL Connector"

Write-Host ""
Write-Host "11. VERIFICANDO BASE DE DATOS..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\database\schema.sql" "schema.sql"
Test-Contenido "$baseDir\database\schema.sql" "CREATE DATABASE.*sede" "Base de datos 'sede'"
Test-Contenido "$baseDir\database\schema.sql" "CREATE TABLE.*entidades" "Tabla entidades"
Test-Contenido "$baseDir\database\schema.sql" "CREATE TABLE.*registros" "Tabla registros"

Write-Host ""
Write-Host "12. VERIFICANDO DOCUMENTACIÓN..." -ForegroundColor Yellow
Write-Host ""

Test-Archivo "$baseDir\README.md" "README.md"
Test-Archivo "$baseDir\INSTRUCCIONES_HIBERNATE.md" "INSTRUCCIONES_HIBERNATE.md"
Test-Archivo "$baseDir\RESUMEN_IMPLEMENTACION.md" "RESUMEN_IMPLEMENTACION.md"

# Verificar que ConexionBD.java NO existe
Write-Host ""
Write-Host "13. VERIFICANDO ARCHIVOS ELIMINADOS..." -ForegroundColor Yellow
Write-Host ""

if (-not (Test-Path "$baseDir\src\main\java\com\sedeelectronica\util\ConexionBD.java")) {
    Write-Host "[OK] ConexionBD.java eliminado correctamente" -ForegroundColor Green
} else {
    Write-Host "[ERROR] ConexionBD.java aún existe (debe eliminarse)" -ForegroundColor Red
    $script:errores++
}

# Intentar compilar
Write-Host ""
Write-Host "14. INTENTANDO COMPILAR CON MAVEN..." -ForegroundColor Yellow
Write-Host ""

if (Get-Command mvn -ErrorAction SilentlyContinue) {
    Push-Location $baseDir
    $output = & mvn clean compile 2>&1
    Pop-Location
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] Compilación exitosa" -ForegroundColor Green
    } else {
        Write-Host "[ERROR] Falló la compilación" -ForegroundColor Red
        Write-Host "Ejecuta manualmente: mvn clean compile" -ForegroundColor Yellow
        $script:errores++
    }
} else {
    Write-Host "[WARNING] Maven no encontrado, no se puede compilar" -ForegroundColor Yellow
    $script:warnings++
}

# RESUMEN FINAL
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "RESUMEN DE VERIFICACIÓN" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($errores -eq 0 -and $warnings -eq 0) {
    Write-Host "✅ PERFECTO! Todo está correcto." -ForegroundColor Green
    Write-Host "   La implementación cumple todos los requisitos." -ForegroundColor Green
} elseif ($errores -eq 0) {
    Write-Host "⚠️  CASI PERFECTO! Hay $warnings advertencias menores." -ForegroundColor Yellow
    Write-Host "   La implementación debería funcionar correctamente." -ForegroundColor Yellow
} else {
    Write-Host "❌ ERRORES ENCONTRADOS: $errores" -ForegroundColor Red
    Write-Host "   Advertencias: $warnings" -ForegroundColor Yellow
    Write-Host "   Revisa los errores indicados arriba." -ForegroundColor Red
}

Write-Host ""
Write-Host "PRÓXIMOS PASOS:" -ForegroundColor Cyan
Write-Host "1. Crear la base de datos: mysql -u root -p < database/schema.sql" -ForegroundColor White
Write-Host "2. Compilar: mvn clean package" -ForegroundColor White
Write-Host "3. Desplegar: Copiar target/SedeElectronicaGF.war a Tomcat/webapps" -ForegroundColor White
Write-Host "4. Acceder: http://localhost:8080/SedeElectronicaGF/" -ForegroundColor White
Write-Host ""
