<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // VALIDAR SESIÓN ADMIN
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 1) {
        response.sendRedirect("login.jsp");
        return;
    }

    String usuario = (String) session.getAttribute("usuario");
%>

<!DOCTYPE html>
<html lang="es">
<head>

    <meta charset="UTF-8">

    <title>
        Panel Administrador | Palacio de Ensueño
    </title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <!-- BOOTSTRAP -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- ICONOS -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>

        body{
            background: #f4f6f9;
            font-family: Arial, sans-serif;
        }

        /* SIDEBAR */
        .sidebar{
            width: 260px;
            height: 100vh;
            position: fixed;
            background: #111827;
            color: white;
            padding-top: 20px;
            overflow-y: auto;
        }

        .sidebar h3{
            text-align: center;
            margin-bottom: 35px;
            font-weight: bold;
        }

        .sidebar a{
            display: block;
            color: white;
            padding: 15px 25px;
            text-decoration: none;
            transition: 0.3s;
        }

        .sidebar a:hover{
            background: #f59e0b;
            color: black;
        }
        
        .sidebar a.active{
            background: #f59e0b;
            color: black;
        }

        /* CONTENIDO */
        .content{
            margin-left: 260px;
            padding: 30px;
        }

        /* BIENVENIDA */
        .welcome{
            background: linear-gradient(to right, #111827, #1f2937);
            color: white;
            padding: 30px;
            border-radius: 15px;
        }

        /* TARJETAS */
        .card-dashboard{
            border: none;
            border-radius: 15px;
            transition: 0.3s;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            height: 100%;
        }

        .card-dashboard:hover{
            transform: translateY(-5px);
        }

        .icon{
            font-size: 50px;
            color: #f59e0b;
            margin-bottom: 15px;
        }

        .btn-custom{
            background: #111827;
            color: white;
        }

        .btn-custom:hover{
            background: #f59e0b;
            color: black;
        }
        
        .mensaje-flotante {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 9999;
            min-width: 300px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            animation: slideInRight 0.5s ease;
        }
        
        @keyframes slideInRight {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

    </style>

</head>
<body>

<!-- ========================================== -->
<!-- SIDEBAR - MENÚ LATERAL                     -->
<!-- ========================================== -->
<div class="sidebar">

    <h3>🏨 Admin Hotel</h3>

    <a href="admin.jsp" class="active">
        <i class="fa fa-chart-line"></i>
        Dashboard
    </a>

    <a href="HabitacionesAdminServlet">
        <i class="fa fa-bed"></i>
        Habitaciones
    </a>

    <a href="ListarReservasServlet">
        <i class="fa fa-calendar-check"></i>
        Reservas
    </a>

    <a href="ListarUsuariosServlet">
        <i class="fa fa-users"></i>
        Usuarios
    </a>

    <a href="ReportesServlet">
        <i class="fa fa-chart-column"></i>
        Reportes
    </a>

    <a href="PerfilServlet">
        <i class="fa fa-user"></i>
        Mi Perfil
    </a>

    <!-- CERRAR SESIÓN -->
    <a href="LogoutServlet">
        <i class="fa fa-right-from-bracket"></i>
        Cerrar Sesión
    </a>

</div>

<!-- ========================================== -->
<!-- CONTENIDO PRINCIPAL                        -->
<!-- ========================================== -->
<div class="content">

    <!-- ========================================== -->
    <!-- MENSAJES FLOTANTES (si vienen por URL)     -->
    <!-- ========================================== -->
    <%
        String msg = request.getParameter("msg");
        String error = request.getParameter("error");
        
        if (msg != null) {
    %>
        <div class="alert alert-success mensaje-flotante alert-dismissible fade show" role="alert">
            <i class="fa fa-check-circle"></i> <%= msg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <%
        }
        if (error != null) {
    %>
        <div class="alert alert-danger mensaje-flotante alert-dismissible fade show" role="alert">
            <i class="fa fa-exclamation-circle"></i> <%= error %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <%
        }
    %>

    <!-- ========================================== -->
    <!-- BIENVENIDA                                 -->
    <!-- ========================================== -->
    <div class="welcome mb-4">

        <h2>
            Bienvenido Administrador,
            <%= usuario %> 👋
        </h2>

        <p class="mb-0">
            Desde este panel podrás administrar habitaciones,
            reservas, usuarios y operaciones del hotel.
        </p>
        
        <p class="mb-0 mt-2 text-warning small">
            <i class="fa fa-clock"></i> Último acceso: <%= new java.util.Date() %>
        </p>

    </div>

    <!-- ========================================== -->
    <!-- TARJETAS DEL DASHBOARD                    -->
    <!-- ========================================== -->
    <div class="row">

        <!-- HABITACIONES -->
        <div class="col-md-4 mb-4">

            <div class="card card-dashboard p-4 text-center">

                <div class="icon">
                    <i class="fa fa-bed"></i>
                </div>

                <h4>Habitaciones</h4>

                <p>
                    Gestiona habitaciones, precios y disponibilidad.
                </p>

                <a href="HabitacionesAdminServlet"
                   class="btn btn-custom">

                    <i class="fa fa-edit"></i> Gestionar

                </a>

            </div>

        </div>

        <!-- RESERVAS -->
        <div class="col-md-4 mb-4">

            <div class="card card-dashboard p-4 text-center">

                <div class="icon">
                    <i class="fa fa-calendar-check"></i>
                </div>

                <h4>Reservas</h4>

                <p>
                    Visualiza y administra todas las reservas.
                </p>

                <a href="ListarReservasServlet"
                   class="btn btn-custom">

                    <i class="fa fa-eye"></i> Ver Reservas

                </a>

            </div>

        </div>

        <!-- USUARIOS -->
        <div class="col-md-4 mb-4">

            <div class="card card-dashboard p-4 text-center">

                <div class="icon">
                    <i class="fa fa-users"></i>
                </div>

                <h4>Usuarios</h4>

                <p>
                    Administra clientes registrados en el sistema.
                </p>

                <a href="ListarUsuariosServlet"
                   class="btn btn-custom">

                    <i class="fa fa-users"></i> Ver Usuarios

                </a>

            </div>

        </div>

        <!-- REPORTES -->
        <div class="col-md-6 mb-4">

            <div class="card card-dashboard p-4 text-center">

                <div class="icon">
                    <i class="fa fa-chart-column"></i>
                </div>

                <h4>Reportes</h4>

                <p>
                    Consulta estadísticas y movimientos del hotel.
                </p>

                <a href="ReportesServlet"
                   class="btn btn-custom">

                    <i class="fa fa-chart-simple"></i> Ver Reportes

                </a>

            </div>

        </div>

        <!-- MI PERFIL -->
        <div class="col-md-6 mb-4">

            <div class="card card-dashboard p-4 text-center">

                <div class="icon">
                    <i class="fa fa-user"></i>
                </div>

                <h4>Mi Perfil</h4>

                <p>
                    Visualiza y actualiza tu información personal.
                </p>

                <a href="PerfilServlet"
                   class="btn btn-custom">

                    <i class="fa fa-user"></i> Ver Perfil

                </a>

            </div>

        </div>

    </div>

    <!-- ========================================== -->
    <!-- INFORMACIÓN ADICIONAL                     -->
    <!-- ========================================== -->
    <div class="row mt-4">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-body">
                    <div class="row text-center">
                        <div class="col-md-3">
                            <i class="fa fa-bed text-warning" style="font-size: 24px;"></i>
                            <p class="mb-0 small text-muted">Total Habitaciones</p>
                            <%
                                // Contar habitaciones (se puede mejorar con una consulta real)
                                int totalHabitaciones = 0;
                                try {
                                    config.Conexion cn = new config.Conexion();
                                    java.sql.Connection con = cn.getConexion();
                                    java.sql.Statement stmt = con.createStatement();
                                    java.sql.ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM habitaciones");
                                    if (rs.next()) totalHabitaciones = rs.getInt(1);
                                    rs.close();
                                    stmt.close();
                                    con.close();
                                } catch (Exception e) {
                                    // Si hay error, mostrar 0
                                }
                            %>
                            <h4><%= totalHabitaciones %></h4>
                        </div>
                        <div class="col-md-3">
                            <i class="fa fa-calendar-check text-success" style="font-size: 24px;"></i>
                            <p class="mb-0 small text-muted">Total Reservas</p>
                            <%
                                int totalReservas = 0;
                                try {
                                    config.Conexion cn = new config.Conexion();
                                    java.sql.Connection con = cn.getConexion();
                                    java.sql.Statement stmt = con.createStatement();
                                    java.sql.ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM reservas");
                                    if (rs.next()) totalReservas = rs.getInt(1);
                                    rs.close();
                                    stmt.close();
                                    con.close();
                                } catch (Exception e) {
                                    // Si hay error, mostrar 0
                                }
                            %>
                            <h4><%= totalReservas %></h4>
                        </div>
                        <div class="col-md-3">
                            <i class="fa fa-users text-primary" style="font-size: 24px;"></i>
                            <p class="mb-0 small text-muted">Total Usuarios</p>
                            <%
                                int totalUsuarios = 0;
                                try {
                                    config.Conexion cn = new config.Conexion();
                                    java.sql.Connection con = cn.getConexion();
                                    java.sql.Statement stmt = con.createStatement();
                                    java.sql.ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM usuarios");
                                    if (rs.next()) totalUsuarios = rs.getInt(1);
                                    rs.close();
                                    stmt.close();
                                    con.close();
                                } catch (Exception e) {
                                    // Si hay error, mostrar 0
                                }
                            %>
                            <h4><%= totalUsuarios %></h4>
                        </div>
                        <div class="col-md-3">
                            <i class="fa fa-sol text-danger" style="font-size: 24px;"></i>
                            <p class="mb-0 small text-muted">Ingresos Totales</p>
                            <%
                                double ingresos = 0;
                                try {
                                    config.Conexion cn = new config.Conexion();
                                    java.sql.Connection con = cn.getConexion();
                                    java.sql.Statement stmt = con.createStatement();
                                    java.sql.ResultSet rs = stmt.executeQuery("SELECT SUM(precio_total) FROM reservas WHERE estado_reserva IN ('CONFIRMADA', 'COMPLETADA')");
                                    if (rs.next()) ingresos = rs.getDouble(1);
                                    rs.close();
                                    stmt.close();
                                    con.close();
                                } catch (Exception e) {
                                    // Si hay error, mostrar 0
                                }
                            %>
                            <h4>S/. <%= String.format("%.2f", ingresos) %></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ========================================== -->
    <!-- FOOTER DEL PANEL                          -->
    <!-- ========================================== -->
    <div class="text-center mt-4 text-muted small">
        <p>
            <i class="fa fa-copyright"></i> 2026 Hotel Palacio de Ensueño - Panel de Administración
        </p>
        <p class="mb-0">
            <span class="badge bg-success">Sistema en línea</span>
            <span class="badge bg-info">v1.0</span>
        </p>
    </div>

</div>

<!-- ========================================== -->
<!-- SCRIPTS                                    -->
<!-- ========================================== -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Auto-cerrar mensajes flotantes después de 5 segundos
    document.addEventListener('DOMContentLoaded', function() {
        const mensajes = document.querySelectorAll('.mensaje-flotante');
        mensajes.forEach(function(mensaje) {
            setTimeout(function() {
                const closeBtn = mensaje.querySelector('.btn-close');
                if (closeBtn) {
                    closeBtn.click();
                }
            }, 5000);
        });
    });
</script>

</body>
</html>