<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%
    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 1) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestionar Usuarios | Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        .sidebar {
            width: 260px;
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
        .content { margin-left: 260px; padding: 30px; }
        .estado-activo { color: #10b981; font-weight: bold; }
        .estado-inactivo { color: #ef4444; font-weight: bold; }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">🏨 Admin Hotel</h3>
    <a href="admin.jsp"><i class="fa fa-chart-line"></i> Dashboard</a>
    <a href="habitaciones_admin.jsp"><i class="fa fa-bed"></i> Habitaciones</a>
    <a href="ListarReservasServlet"><i class="fa fa-calendar-check"></i> Reservas</a>
    <a href="ListarUsuariosServlet" class="active"><i class="fa fa-users"></i> Usuarios</a>
    <a href="#"><i class="fa fa-money-bill"></i> Pagos</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
</div>

<div class="content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fa fa-users"></i> Gestión de Usuarios</h2>
        <a href="admin.jsp" class="btn btn-dark">
            <i class="fa fa-arrow-left"></i> Volver
        </a>
    </div>

    <%
        List<Map<String, String>> usuarios = (List<Map<String, String>>) request.getAttribute("usuarios");
        if (usuarios == null || usuarios.isEmpty()) {
    %>
        <div class="alert alert-info">
            <i class="fa fa-info-circle"></i> No hay usuarios registrados.
        </div>
    <%
        } else {
    %>
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Rol</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Map<String, String> u : usuarios) {
                            String estadoClase = "estado-" + u.get("estado").toLowerCase();
                    %>
                    <tr>
                        <td><%= u.get("id") %></td>
                        <td><%= u.get("nombres") %></td>
                        <td><%= u.get("apellidos") %></td>
                        <td><%= u.get("telefono") %></td>
                        <td><%= u.get("correo") %></td>
                        <td><span class="badge bg-info"><%= u.get("rol") %></span></td>
                        <td class="<%= estadoClase %>"><%= u.get("estado") %></td>
                        <td>
                            <button class="btn btn-sm btn-warning" onclick="editarUsuario(<%= u.get("id") %>)">
                                <i class="fa fa-edit"></i>
                            </button>
                            <button class="btn btn-sm btn-danger" onclick="eliminarUsuario(<%= u.get("id") %>)">
                                <i class="fa fa-trash"></i>
                            </button>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    <%
        }
    %>
</div>

<script>
    function editarUsuario(id) {
        alert("Funcionalidad en desarrollo - Editar usuario ID: " + id);
    }
    
    function eliminarUsuario(id) {
        if (confirm("¿Estás seguro de eliminar este usuario?")) {
            alert("Funcionalidad en desarrollo - Eliminar usuario ID: " + id);
        }
    }
</script>

</body>
</html>