<%-- 
    Document   : triaje
    Created on : 30 jul 2026, 11:32:14 p. m.
    Author     : samuel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="hospital.triage.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Realizar Triaje</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 700px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
        }
        .form-group textarea {
            height: 80px;
            resize: vertical;
        }
        .btn-submit {
            background: #e67e22;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
        }
        .btn-submit:hover {
            background: #d35400;
        }
        .btn-back {
            background: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            margin-bottom: 20px;
        }
        .btn-back:hover {
            background: #2980b9;
        }
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <button class="btn-back" onclick="window.location.href='index.jsp'">← Volver al Dashboard</button>
        <h2>🩺 Realizar Triaje</h2>
        
        <%
            String success = request.getParameter("success");
            if (success != null && success.equals("1")) {
        %>
            <div class="success-message">✅ Triaje guardado exitosamente</div>
        <%
            }
            String error = request.getParameter("error");
            String msg = request.getParameter("msg");
            if (error != null && error.equals("1")) {
        %>
            <div class="error-message">❌ Error: <%= msg != null ? msg : "No se pudo guardar el triaje" %></div>
        <%
            }
        %>
        
        <form action="TriageServlet" method="POST">
            <div class="form-group">
                <label>Cédula del Paciente:</label>
                <input type="text" name="cedula" required placeholder="Ingrese la cédula del paciente">
            </div>
            
            <div class="form-group">
                <label>Signos Vitales</label>
            </div>
            
            <div class="form-group">
                <label>Temperatura (°C):</label>
                <input type="number" step="0.1" name="temperatura" required>
            </div>
            
            <div class="form-group">
                <label>Presión Arterial (mmHg):</label>
                <input type="text" name="presion" placeholder="Ej: 120/80" required>
            </div>
            
            <div class="form-group">
                <label>Frecuencia Cardíaca (lat/min):</label>
                <input type="number" name="fc" required>
            </div>
            
            <div class="form-group">
                <label>Frecuencia Respiratoria (resp/min):</label>
                <input type="number" name="fr" required>
            </div>
            
            <div class="form-group">
                <label>Saturación de Oxígeno (%):</label>
                <input type="number" name="saturacion" required>
            </div>
            
            <div class="form-group">
                <label>Dolor (escala 1-10):</label>
                <input type="number" name="dolor" min="1" max="10" required>
            </div>
            
            <div class="form-group">
                <label>Síntomas:</label>
                <textarea name="sintomas" required></textarea>
            </div>
            
            <div class="form-group">
                <label>Prioridad:</label>
                <select name="prioridad" required>
                    <option value="1-Critico">1 - Crítico</option>
                    <option value="2-Emergencia">2 - Emergencia</option>
                    <option value="3-Urgente">3 - Urgente</option>
                    <option value="4-Menos Urgente">4 - Menos Urgente</option>
                    <option value="5-No Urgente">5 - No Urgente</option>
                </select>
            </div>
            
            <button type="submit" class="btn-submit">Guardar Triaje</button>
        </form>
    </div>
</body>
</html>