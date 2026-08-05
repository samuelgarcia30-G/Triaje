<%-- 
    Document   : diagnostico
    Created on : 31 jul 2026, 12:13:23 a. m.
    Author     : samuel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="hospital.triage.model.Usuario"%>
<%@page import="hospital.triage.db.conexionDB"%>
<%@page import="java.sql.*"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // ⭐ OBTENER EL ID DE LA URL
    String idTriajeStr = request.getParameter("id");
    int idTriaje = 0;
    String nombrePaciente = "";
    String cedulaPaciente = "";
    
    // ⭐ SI NO VIENE ID, BUSCAR EL ÚLTIMO TRIAJE
    if (idTriajeStr == null || idTriajeStr.isEmpty()) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = conexionDB.getConnection();
            // Obtener el último triaje registrado
            String query = "SELECT t.id_triaje, p.nombre_completo, p.cedula "
                         + "FROM triaje t "
                         + "JOIN pacientes p ON t.id_paciente = p.id_paciente "
                         + "ORDER BY t.id_triaje DESC LIMIT 1";
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            if (rs.next()) {
                idTriaje = rs.getInt("id_triaje");
                nombrePaciente = rs.getString("nombre_completo");
                cedulaPaciente = rs.getString("cedula");
            }
        } catch (SQLException e) {
            // Error
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (SQLException e) {}
        }
    } else {
        // ⭐ SI VIENE ID, BUSCAR ESE TRIAJE
        try {
            idTriaje = Integer.parseInt(idTriajeStr);
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
                conn = conexionDB.getConnection();
                String query = "SELECT p.nombre_completo, p.cedula FROM triaje t "
                             + "JOIN pacientes p ON t.id_paciente = p.id_paciente "
                             + "WHERE t.id_triaje = ?";
                ps = conn.prepareStatement(query);
                ps.setInt(1, idTriaje);
                rs = ps.executeQuery();
                if (rs.next()) {
                    nombrePaciente = rs.getString("nombre_completo");
                    cedulaPaciente = rs.getString("cedula");
                }
            } catch (SQLException e) {
                // Error
            } finally {
                try {
                    if (rs != null) rs.close();
                    if (ps != null) ps.close();
                } catch (SQLException e) {}
            }
        } catch (NumberFormatException e) {
            // ID inválido
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Diagnóstico</title>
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
        .form-group input, .form-group textarea, .form-group select {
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
            background: #9b59b6;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
        }
        .btn-submit:hover {
            background: #8e44ad;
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
        .info-box {
            background: #ecf0f1;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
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
        .warning-message {
            background: #fff3cd;
            color: #856404;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <button class="btn-back" onclick="window.location.href='index.jsp'">← Volver al Dashboard</button>
        <h2>💊 Registro de Diagnóstico</h2>
        
        <%
            String success = request.getParameter("success");
            if (success != null && success.equals("1")) {
        %>
            <div class="success-message">✅ Diagnóstico guardado exitosamente</div>
        <%
            }
            String error = request.getParameter("error");
            if (error != null && error.equals("1")) {
        %>
            <div class="error-message">❌ Error al guardar el diagnóstico</div>
        <%
            }
        %>
        
        <div class="info-box">
            <p><strong>ID Triaje:</strong> <span style="font-size: 20px; color: #2c3e50;"><%= idTriaje > 0 ? idTriaje : "No especificado" %></span></p>
            <% if (idTriaje > 0) { %>
                <p><strong>Paciente:</strong> <%= !nombrePaciente.isEmpty() ? nombrePaciente : "No encontrado" %></p>
                <p><strong>Cédula:</strong> <%= !cedulaPaciente.isEmpty() ? cedulaPaciente : "No encontrada" %></p>
            <% } else { %>
                <div class="warning-message">
                    ⚠️ <strong>No se encontró un ID de triaje válido.</strong><br>
                    Para usar esta página, accede con un ID específico:<br>
                    <code>diagnostico.jsp?id=1</code>
                </div>
            <% } %>
        </div>
        
        <form action="DiagnosticoServlet" method="POST">
            <input type="hidden" name="idTriaje" value="<%= idTriaje %>">
            
            <div class="form-group">
                <label>Diagnóstico Principal:</label>
                <input type="text" name="diagnosticoPrincipal" required>
            </div>
            
            <div class="form-group">
                <label>Diagnóstico Secundario:</label>
                <textarea name="diagnosticoSecundario"></textarea>
            </div>
            
            <div class="form-group">
                <label>Tratamiento:</label>
                <textarea name="tratamiento" required></textarea>
            </div>
            
            <div class="form-group">
                <label>Observaciones:</label>
                <textarea name="observaciones"></textarea>
            </div>
            
            <button type="submit" class="btn-submit">Guardar Diagnóstico</button>
        </form>
    </div>
</body>
</html>