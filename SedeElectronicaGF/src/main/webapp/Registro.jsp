<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sede Electrónica GF - Registro</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .container {
            max-width: 700px;
            width: 100%;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 40px;
            animation: fadeIn 0.6s ease-in;
        }
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        h1 {
            text-align: center;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 30px;
            color: #2d3748;
            text-transform: uppercase;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        td {
            padding: 12px 8px;
            vertical-align: middle;
        }
        .label {
            font-weight: 600;
            width: 35%;
            color: #4a5568;
            font-size: 14px;
        }
        input[type="text"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        input[type="text"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            background: white;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        .button-container {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }
        button {
            padding: 14px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
            font-size: 15px;
            color: white;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }
        button:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
        }
        .btn-secondary {
            background: linear-gradient(135deg, #718096 0%, #4a5568 100%);
            box-shadow: 0 4px 15px rgba(113, 128, 150, 0.4);
        }
        .btn-secondary:hover {
            box-shadow: 0 6px 20px rgba(113, 128, 150, 0.6);
        }
    </style>
    <script>
        function validarFormulario() {
            var dni = document.getElementById("dni").value.trim();
            var nombre = document.getElementById("nombre").value.trim();
            var apellidos = document.getElementById("apellidos").value.trim();
            var tramite = document.getElementById("tramite").value.trim();
            var entidad = document.getElementById("entidad").value;
            
            if (dni === "" || nombre === "" || apellidos === "" || tramite === "" || entidad === "") {
                alert("Todos los campos son obligatorios");
                return false;
            }
            
            return true;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>📝 Nuevo Registro</h1>
        
        <form action="ServletRegistro" method="post" onsubmit="return validarFormulario();">
            <input type="hidden" name="accion" value="grabar">
            
            <table>
                <tr>
                    <td class="label">DNI solicitante:</td>
                    <td><input type="text" id="dni" name="dni" maxlength="10" placeholder="Ingrese DNI"></td>
                </tr>
                <tr>
                    <td class="label">NOMBRE solicitante:</td>
                    <td><input type="text" id="nombre" name="nombre" maxlength="100" placeholder="Ingrese nombre"></td>
                </tr>
                <tr>
                    <td class="label">APELLIDOS solicitante:</td>
                    <td><input type="text" id="apellidos" name="apellidos" maxlength="200" placeholder="Ingrese apellidos"></td>
                </tr>
                <tr>
                    <td class="label">TRÁMITE:</td>
                    <td><input type="text" id="tramite" name="tramite" maxlength="200" placeholder="Ingrese trámite"></td>
                </tr>
                <tr>
                    <td class="label">ENTIDAD:</td>
                    <td>
                        <select id="entidad" name="entidad">
                            <option value="">Seleccione una entidad</option>
                            <c:forEach items="${entidades}" var="entidad">
                                <option value="${entidad.idEntidad}">${entidad.nombreEntidad}</option>
                            </c:forEach>
                        </select>
                    </td>
                </tr>
            </table>
            
            <div class="button-container">
                <button type="button" class="btn-secondary" onclick="location.href='index.jsp'">🏠 Volver</button>
                <button type="submit">✔️ Grabar</button>
            </div>
        </form>
    </div>
</body>
</html>
