<%-- 
    Document   : listaPacientes
    Created on : 31 jul 2026, 12:12:45 a. m.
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
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Lista de Pacientes</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #2c3e50;
            color: white;
        }
        tr:hover {
            background: #f5f5f5;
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
        .btn-triaje {
            background: #e67e22;
            color: white;
            padding: 5px 10px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 12px;
        }
        .btn-triaje:hover {
            background: #d35400;
        }
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }
        .no-data {
            text-align: center;
            color: #666;
            padding: 20px;
        }
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .info-box {
            background: #e7f3ff;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #2196F3;
        }
        .info-box strong {
            color: #0d47a1;
        }
    </style>
</head>
<body>
    <div class="container">
        <button class="btn-back" onclick="window.location.href='index.jsp'">← Volver al Dashboard</button>
        <h2>📋 Lista de Pacientes</h2>
        
        <div class="info-box">
            <strong>ℹ️ Información:</strong> Mostrando todos los pacientes registrados en el sistema.
        </div>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Cédula</th>
                    <th>Teléfono</th>
                    <th>Fecha Registro</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;
                    boolean hayError = false;
                    String errorMsg = "";
                    
                    try {
                        // ⭐ Obtener conexión NUEVA cada vez
                        conn = conexionDB.getConnection();
                        
                        // ⭐ Verificar conexión
                        if (conn == null) {
                            throw new SQLException("No se pudo establecer conexión con la base de datos");
                        }
                        
                        String query = "SELECT * FROM pacientes ORDER BY fecha_registro DESC";
                        ps = conn.prepareStatement(query);
                        rs = ps.executeQuery();
                        
                        boolean hayDatos = false;
                        while (rs.next()) {
                            hayDatos = true;
                            int idPaciente = rs.getInt("id_paciente");
                %>
                <tr>
                    <td><%= idPaciente %></td>
                    <td><%= rs.getString("nombre_completo") != null ? rs.getString("nombre_completo") : "N/A" %></td>
                    <td><%= rs.getString("cedula") != null ? rs.getString("cedula") : "N/A" %></td>
                    <td><%= rs.getString("telefono") != null ? rs.getString("telefono") : "N/A" %></td>
                    <td><%= rs.getString("fecha_registro") != null ? rs.getString("fecha_registro") : "N/A" %></td>
                    <td>
                        <a href="triaje.jsp?cedula=<%= rs.getString("cedula") %>" class="btn-triaje">Realizar Triaje</a>
                    </td>
                </tr>
                <%
                        }
                        if (!hayDatos) {
                %>
                <tr>
                    <td colspan="6" class="no-data">📭 No hay pacientes registrados</td>
                </tr>
                <%
                        }
                    } catch (SQLException e) {
                        hayError = true;
                        errorMsg = e.getMessage();
                %>
                <tr>
                    <td colspan="6" class="error-message">
                        <strong>❌ Error de base de datos:</strong> <%= e.getMessage() %>
                        <br><small>Verifica que MySQL esté corriendo en XAMPP</small>
                    </td>
                </tr>
                <%
                    } catch (Exception e) {
                        hayError = true;
                        errorMsg = e.getMessage();
                %>
                <tr>
                    <td colspan="6" class="error-message">
                        <strong>❌ Error inesperado:</strong> <%= e.getMessage() %>
                    </td>
                </tr>
                <%
                    } finally {
                        // ⭐ Cerrar SOLO ResultSet y PreparedStatement
                        // ⭐ NO cerrar la conexión (conn) aquí
                        try {
                            if (rs != null) rs.close();
                        } catch (SQLException e) {}
                        try {
                            if (ps != null) ps.close();
                        } catch (SQLException e) {}
                        // ⭐ LA CONEXIÓN SE CIERRA AUTOMÁTICAMENTE AL FINALIZAR LA PÁGINA
                    }
                %>
            </tbody>
        </table>
        
        <% if (hayError) { %>
            <div style="margin-top: 20px; padding: 15px; background: #fff3cd; border: 1px solid #ffeaa7; border-radius: 5px;">
                <h4 style="color: #856404; margin-top: 0;">🔧 Soluciones para el error:</h4>
                <ul style="color: #856404;">
                    <li>Verifica que <strong>XAMPP</strong> esté ejecutándose</li>
                    <li>Confirma que <strong>MySQL</strong> esté en estado "Running" (verde)</li>
                    <li>Revisa que la base de datos <strong>hospital_triage</strong> exista</li>
                    <li>Ejecuta el script SQL para crear las tablas nuevamente</li>
                    <li>Reinicia XAMPP y NetBeans</li>
                </ul>
            </div>
        <% } %>
    </div>
</body>
</html>