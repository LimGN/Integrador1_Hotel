<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("rol") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String usuario = (String) session.getAttribute("usuario");
    boolean esAdmin = (int) session.getAttribute("rol") == 1;
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mi Perfil | Palacio de Ensueño</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            background: #111827;
            color: white;
            padding-top: 20px;
        }
        .sidebar a {
            display: block;
            color: white;
            padding: 15px 25px;
            text-decoration: none;
            transition: 0.3s;
        }
        .sidebar a:hover { background: #f59e0b; color: black; }
        .sidebar a.active { background: #f59e0b; color: black; }
        .content {
            margin-left: 250px;
            padding: 30px;
        }
        .perfil-header {
            background: linear-gradient(135deg, #1a1a2e, #16213e);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 30px;
        }
        .perfil-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: #f59e0b;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            color: white;
            margin: 0 auto 15px;
        }
        .perfil-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        .campo-label {
            font-weight: 600;
            color: #4b5563;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .campo-valor {
            font-size: 16px;
            padding: 8px 0;
            border-bottom: 1px solid #e5e7eb;
        }
        .campo-valor:last-child { border-bottom: none; }
        .estado-activo { color: #10b981; font-weight: bold; }
        .estado-inactivo { color: #ef4444; font-weight: bold; }
        .btn-editar {
            background: #f59e0b;
            color: #1a1a2e;
            font-weight: 600;
        }
        .btn-editar:hover {
            background: #d97706;
            color: white;
        }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">🏨 Palacio</h3>
    <%
        if (esAdmin) {
    %>
        <a href="admin.jsp"><i class="fa fa-chart-line"></i> Dashboard</a>
        <a href="HabitacionesAdminServlet"><i class="fa fa-bed"></i> Habitaciones</a>
        <a href="ListarReservasServlet"><i class="fa fa-calendar-check"></i> Reservas</a>
        <a href="ListarUsuariosServlet"><i class="fa fa-users"></i> Usuarios</a>
        <a href="PerfilServlet" class="active"><i class="fa fa-user"></i> Mi Perfil</a>
        <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
    <%
        } else {
    %>
        <a href="usuario.jsp"><i class="fa fa-home"></i> Inicio</a>
        <a href="index.jsp"><i class="fa fa-bed"></i> Buscar Habitaciones</a>
        <a href="MisReservasServlet"><i class="fa fa-calendar"></i> Mis Reservas</a>
        <a href="PerfilServlet" class="active"><i class="fa fa-user"></i> Mi Perfil</a>
        <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
    <%
        }
    %>
</div>

<div class="content">
    <!-- Header -->
    <div class="perfil-header text-center">
        <div class="perfil-avatar">
            <i class="fa fa-user"></i>
        </div>
        <h2><%= usuario %></h2>
        <p class="mb-0">
            <span class="badge bg-warning text-dark"><%= esAdmin ? "Administrador" : "Cliente" %></span>
        </p>
    </div>

    <!-- Mensajes -->
    <% if (msg != null) { %>
        <div class="alert alert-success alert-dismissible fade show">
            <i class="fa fa-check-circle"></i> <%= msg %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>
    
    <% if (error != null) { %>
        <div class="alert alert-danger alert-dismissible fade show">
            <i class="fa fa-exclamation-circle"></i> <%= error %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <!-- Datos del Perfil -->
    <div class="perfil-card">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4><i class="fa fa-id-card"></i> Mis Datos Personales</h4>
            <button class="btn btn-editar" onclick="toggleEdicion()">
                <i class="fa fa-edit"></i> Editar Perfil
            </button>
        </div>

        <!-- Vista de datos (modo lectura) -->
        <div id="vistaLectura">
            <div class="row">
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-user"></i> Nombres</div>
                    <div class="campo-valor"><%= request.getAttribute("nombres") != null ? request.getAttribute("nombres") : "No registrado" %></div>
                </div>
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-user"></i> Apellidos</div>
                    <div class="campo-valor"><%= request.getAttribute("apellidos") != null ? request.getAttribute("apellidos") : "No registrado" %></div>
                </div>
            </div>
            <div class="row mt-3">
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-phone"></i> Teléfono</div>
                    <div class="campo-valor"><%= request.getAttribute("telefono") != null ? request.getAttribute("telefono") : "No registrado" %></div>
                </div>
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-envelope"></i> Correo Electrónico</div>
                    <div class="campo-valor"><%= request.getAttribute("correo") != null ? request.getAttribute("correo") : "No registrado" %></div>
                </div>
            </div>
            <div class="row mt-3">
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-id-badge"></i> Rol</div>
                    <div class="campo-valor"><span class="badge bg-info"><%= request.getAttribute("rol") != null ? request.getAttribute("rol") : "Cliente" %></span></div>
                </div>
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-calendar"></i> Fecha de Registro</div>
                    <div class="campo-valor"><%= request.getAttribute("fechaRegistro") != null ? request.getAttribute("fechaRegistro") : "No disponible" %></div>
                </div>
            </div>
            <div class="row mt-3">
                <div class="col-md-6">
                    <div class="campo-label"><i class="fa fa-circle"></i> Estado</div>
                    <div class="campo-valor">
                        <span class="<%= "Activo".equals(request.getAttribute("estado")) ? "estado-activo" : "estado-inactivo" %>">
                            <%= request.getAttribute("estado") != null ? request.getAttribute("estado") : "Activo" %>
                        </span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Formulario de edición (oculto) -->
        <div id="vistaEdicion" style="display: none;">
            <form action="PerfilServlet" method="post">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Nombres *</label>
                        <input type="text" name="nombres" class="form-control" 
                               value="<%= request.getAttribute("nombres") != null ? request.getAttribute("nombres") : "" %>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Apellidos *</label>
                        <input type="text" name="apellidos" class="form-control" 
                               value="<%= request.getAttribute("apellidos") != null ? request.getAttribute("apellidos") : "" %>" required>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Teléfono *</label>
                        <input type="text" name="telefono" class="form-control" 
                               value="<%= request.getAttribute("telefono") != null ? request.getAttribute("telefono") : "" %>" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Correo Electrónico *</label>
                        <input type="email" name="correo" class="form-control" 
                               value="<%= request.getAttribute("correo") != null ? request.getAttribute("correo") : "" %>" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label">Nueva Contraseña <small class="text-muted">(dejar en blanco para no cambiar)</small></label>
                    <input type="password" name="contrasena" class="form-control" placeholder="Ingresa nueva contraseña">
                </div>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-warning">
                        <i class="fa fa-save"></i> Guardar Cambios
                    </button>
                    <button type="button" class="btn btn-secondary" onclick="toggleEdicion()">
                        <i class="fa fa-times"></i> Cancelar
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Botón volver -->
    <div class="mt-4">
        <%
            if (esAdmin) {
        %>
            <a href="admin.jsp" class="btn btn-dark">
                <i class="fa fa-arrow-left"></i> Volver al Dashboard
            </a>
        <%
            } else {
        %>
            <a href="usuario.jsp" class="btn btn-dark">
                <i class="fa fa-arrow-left"></i> Volver al Panel
            </a>
        <%
            }
        %>
    </div>
</div>

<script>
    function toggleEdicion() {
        const lectura = document.getElementById('vistaLectura');
        const edicion = document.getElementById('vistaEdicion');
        
        if (lectura.style.display !== 'none') {
            lectura.style.display = 'none';
            edicion.style.display = 'block';
        } else {
            lectura.style.display = 'block';
            edicion.style.display = 'none';
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>