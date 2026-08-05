<%-- 
    Document   : index
    Created on : 30 jul 2026, 11:31:25 p. m.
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
    <title>Dashboard - Sistema de Triaje</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }
        
        .navbar {
            background: #2c3e50;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .navbar-brand {
            font-size: 24px;
            font-weight: bold;
        }
        
        .navbar-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .btn-logout {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
        }
        
        .btn-logout:hover {
            background: #c0392b;
        }
        
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .card h3 {
            color: #666;
            font-size: 14px;
        }
        
        .card .number {
            font-size: 36px;
            font-weight: bold;
            color: #2c3e50;
            margin: 10px 0;
        }
        
        .card .label {
            color: #666;
        }
        
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .menu-item {
            background: white;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            cursor: pointer;
            transition: transform 0.3s;
            text-decoration: none;
            color: #333;
            display: block;
        }
        
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .menu-item .icon {
            font-size: 48px;
            margin-bottom: 15px;
        }
        
        .menu-item h3 {
            margin-bottom: 10px;
        }
        
        .menu-item p {
            color: #666;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand">🏥 Hospital Triaje</div>
        <div class="navbar-info">
            <span>Bienvenido, <%= usuario.getNombreCompleto() %></span>
            <span>Rol: <%= usuario.getRol() %></span>
            <form action="LogoutServlet" method="POST" style="display:inline;">
                <button type="submit" class="btn-logout">Cerrar Sesión</button>
            </form>
        </div>
    </nav>
    
    <div class="container">
        <div class="dashboard-grid">
            <div class="card">
                <h3>PACIENTES ATENDIDOS</h3>
                <div class="number">0</div>
                <div class="label">Total hoy</div>
            </div>
            <div class="card">
                <h3>EN ESPERA</h3>
                <div class="number">0</div>
                <div class="label">Pacientes en triaje</div>
            </div>
            <div class="card">
                <h3>CRÍTICOS</h3>
                <div class="number">0</div>
                <div class="label">Prioridad alta</div>
            </div>
        </div>
        
        <h2 style="margin-bottom: 20px;">Menú Principal</h2>
        <div class="menu-grid">
    <a href="registrarPaciente.jsp" class="menu-item">
        <div class="icon">👤</div>
        <h3>Registrar Paciente</h3>
        <p>Ingresar nuevo paciente al sistema</p>
    </a>
    
    <a href="triaje.jsp" class="menu-item">
        <div class="icon">🩺</div>
        <h3>Realizar Triaje</h3>
        <p>Evaluar y clasificar pacientes</p>
    </a>
    
    <a href="listaPacientes.jsp" class="menu-item">  <!-- ✅ CORRECTO -->
        <div class="icon">📋</div>
        <h3>Lista de Pacientes</h3>
        <p>Ver todos los pacientes registrados</p>
    </a>
    
    <a href="diagnostico.jsp" class="menu-item">    <!-- ✅ CORRECTO -->
        <div class="icon">💊</div>
        <h3>Diagnóstico</h3>
        <p>Registrar diagnóstico y tratamiento</p>
    </a>
</div>