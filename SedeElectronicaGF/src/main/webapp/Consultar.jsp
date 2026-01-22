<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sede Electrónica GF - Consultar</title>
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
            background-color: #f7fafc;
            color: #2d3748;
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
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
            box-shadow: 0 4px 15px rgba(72, 187, 120, 0.4);
        }
        .btn-secondary:hover {
            box-shadow: 0 6px 20px rgba(72, 187, 120, 0.6);
        }
        .mensaje-error {
            text-align: center;
            padding: 30px;
            background: #fff5f5;
            border-radius: 12px;
            border-left: 4px solid #e53e3e;
            margin: 20px 0;
        }
        .mensaje-error p {
            color: #742a2a;
            font-size: 16px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📊 Resultado de Búsqueda</h1>
        
        <c:choose>
            <c:when test="${not empty registro}">
                <table>
                    <tr>
                        <td class="label">DNI solicitante:</td>
                        <td><input type="text" value="${registro.dniSolicitante}" disabled></td>
                    </tr>
                    <tr>
                        <td class="label">NOMBRE solicitante:</td>
                        <td><input type="text" value="${registro.nombreSolicitante}" disabled></td>
                    </tr>
                    <tr>
                        <td class="label">APELLIDOS solicitante:</td>
                        <td><input type="text" value="${registro.apellidosSolicitante}" disabled></td>
                    </tr>
                    <tr>
                        <td class="label">TRÁMITE:</td>
                        <td><input type="text" value="${registro.tramite}" disabled></td>
                    </tr>
                    <tr>
                        <td class="label">ENTIDAD:</td>
                        <td><input type="text" value="${registro.nombreEntidad}" disabled></td>
                    </tr>
                </table>
            </c:when>
            <c:when test="${noExiste}">
                <div class="mensaje-error">
                    <p>⚠️ El número de registro no existe en el sistema.</p>
                </div>
            </c:when>
        </c:choose>
        
        <div class="button-container">
            <button onclick="location.href='ServletRegistro?accion=buscar'">🔍 Nueva Búsqueda</button>
            <button class="btn-secondary" onclick="location.href='ServletRegistro?accion=registro'">📝 Nuevo Registro</button>
        </div>
    </div>
</body>
</html>
