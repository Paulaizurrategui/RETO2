<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sede Electrónica GF - Buscar</title>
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
            max-width: 500px;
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
        .form-group {
            margin: 25px 0;
        }
        label {
            font-weight: 600;
            display: block;
            margin-bottom: 12px;
            color: #4a5568;
            font-size: 15px;
        }
        input[type="text"] {
            width: 100%;
            padding: 14px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        input[type="text"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        .button-container {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        button {
            flex: 1;
            padding: 14px 25px;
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
            var numeroRegistro = document.getElementById("numeroRegistro").value.trim();
            
            if (numeroRegistro === "") {
                alert("Debe introducir un número de registro");
                return false;
            }
            
            return true;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>🔍 Buscar Registro</h1>
        
        <form action="ServletRegistro" method="get" onsubmit="return validarFormulario();">
            <input type="hidden" name="accion" value="consultar">
            
            <div class="form-group">
                <label for="numeroRegistro">Número de Registro:</label>
                <input type="text" id="numeroRegistro" name="numeroRegistro" 
                       placeholder="Ingrese el número de registro">
            </div>
            
            <div class="button-container">
                <button type="button" class="btn-secondary" onclick="location.href='index.jsp'">🏠 Volver</button>
                <button type="submit">🔍 Buscar</button>
            </div>
        </form>
    </div>
</body>
</html>
            
            <div class="form-group">
                <label>Número Registro:</label>
                <input type="text" id="numeroRegistro" name="numeroRegistro" maxlength="20">
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <p class="error"><%= request.getAttribute("error") %></p>
            <% } %>
            
            <div class="button-container">
                <button type="submit">Buscar</button>
            </div>
        </form>
    </div>
</body>
</html>
