<%-- 
    Document   : registrarPaciente
    Created on : 30 jul 2026, 11:31:52 p. m.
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
    <title>Registrar Paciente</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        
        .container {
            max-width: 600px;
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
        
        .form-group input, .form-group textarea {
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
            background: #2ecc71;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
        }
        
        .btn-submit:hover {
            background: #27ae60;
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
        <h2>Registrar Nuevo Paciente</h2>
        
        <%
            String success = request.getParameter("success");
            if (success != null && success.equals("1")) {
        %>
            <div class="success-message">Paciente registrado exitosamente</div>
        <%
            }
            String error = request.getParameter("error");
            if (error != null && error.equals("1")) {
        %>
            <div class="error-message">Error al registrar el paciente</div>
        <%
            }
        %>
        
        <form action="RegistrarPacienteServlet" method="POST">
            <div class="form-group">
                <label>Nombre Completo:</label>
                <input type="text" name="nombre" required>
            </div>
            
            <div class="form-group">
                <label>Cédula:</label>
                <input type="text" name="cedula" required>
            </div>
            
            <div class="form-group">
                <label>Fecha de Nacimiento:</label>
                <input type="date" name="fechaNacimiento" required>
            </div>
            
            <div class="form-group">
                <label>Teléfono:</label>
                <input type="text" name="telefono">
            </div>
            
            <div class="form-group">
                <label>Dirección:</label>
                <input type="text" name="direccion">
            </div>
            
            <div class="form-group">
                <label>Alergias:</label>
                <textarea name="alergias"></textarea>
            </div>
            
            <div class="form-group">
                <label>Antecedentes Médicos:</label>
                <textarea name="antecedentes"></textarea>
            </div>
            
            <button type="submit" class="btn-submit">Registrar Paciente</button>
        </form>
    </div>
</body>
</html>
