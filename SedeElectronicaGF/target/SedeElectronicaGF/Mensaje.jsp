<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sede Electrónica GF - Mensaje</title>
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
            max-width: 650px;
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
        .mensaje {
            margin: 25px 0;
            padding: 30px;
            text-align: center;
            border-radius: 15px;
        }
        .mensaje-exito {
            background: linear-gradient(135deg, #d4fc79 0%, #96e6a1 100%);
            border-left: 5px solid #38a169;
        }
        .mensaje-error {
            background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%);
            border-left: 5px solid #e53e3e;
        }
        .mensaje p {
            margin: 12px 0;
        }
        .titulo {
            font-weight: 700;
            font-size: 18px;
            color: #2d3748;
            margin-bottom: 15px;
        }
        .descripcion {
            font-size: 15px;
            color: #4a5568;
            line-height: 1.6;
        }
        .detalles {
            font-size: 14px;
            margin-top: 15px;
            padding: 15px;
            background: white;
            border-radius: 10px;
            font-weight: 600;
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
    </style>
</head>
<body>
    <div class="container">
        <h1>Sede Electrónica GF</h1>
        
        <div class="mensaje ${mensaje.exito ? 'mensaje-exito' : 'mensaje-error'}">
            <c:choose>
                <c:when test="${mensaje.exito}">
                    <div style="font-size: 40px; margin-bottom: 15px;">✅</div>
                    <p class="titulo">${mensaje.titulo}</p>
                    <p class="descripcion">${mensaje.descripcion}</p>
                    <c:if test="${not empty mensaje.numeroRegistro}">
                        <div class="detalles">
                            <div>📝 Número registro: ${mensaje.numeroRegistro}</div>
                            <c:if test="${not empty mensaje.fechaRegistro}">
                                <div style="margin-top: 8px;">📅 Fecha: ${mensaje.fechaRegistro}</div>
                            </c:if>
                        </div>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <div style="font-size: 40px; margin-bottom: 15px;">❌</div>
                    <p class="titulo">${mensaje.titulo}</p>
                    <p class="descripcion">${mensaje.descripcion}</p>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="button-container">
            <button onclick="location.href='ServletRegistro?accion=buscar'">🔍 Consulta Registro</button>
            <button class="btn-secondary" onclick="location.href='ServletRegistro?accion=registro'">📝 Nuevo Registro</button>
        </div>
    </div>
</body>
</html>
