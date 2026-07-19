<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
    response.setContentType("text/html; charset=UTF-8");

    if (session.getAttribute("rol") == null ||
        (int) session.getAttribute("rol") != 2) {
        response.sendRedirect("login.jsp");
        return;
    }
    String usuario = (String) session.getAttribute("usuario");
    
    // Obtener mensajes sin caracteres especiales
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Historial de Reservas | Palacio de Ensueño</title>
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
        .content { margin-left: 250px; padding: 30px; }
        .estado-pendiente { color: #f59e0b; font-weight: bold; }
        .estado-confirmada { color: #10b981; font-weight: bold; }
        .estado-cancelada { color: #ef4444; font-weight: bold; }
        .estado-completada { color: #3b82f6; font-weight: bold; }
        .badge-pendiente { background: #f59e0b; color: white; }
        .badge-confirmada { background: #10b981; color: white; }
        .badge-cancelada { background: #ef4444; color: white; }
        .badge-completada { background: #3b82f6; color: white; }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">Palacio</h3>
    <a href="usuario.jsp"><i class="fa fa-home"></i> Inicio</a>
    <a href="index.jsp"><i class="fa fa-bed"></i> Buscar Habitaciones</a>
    <a href="MisReservasServlet" class="active"><i class="fa fa-history"></i> Historial</a>
    <a href="PerfilServlet"><i class="fa fa-user"></i> Mi Perfil</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesion</a>
</div>

<div class="content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fa fa-history"></i> Historial de Reservas</h2>
        <a href="usuario.jsp" class="btn btn-dark">
            <i class="fa fa-arrow-left"></i> Volver al Panel
        </a>
    </div>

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

    <%
        List<Map<String, String>> reservas = (List<Map<String, String>>) request.getAttribute("reservas");
        if (reservas == null || reservas.isEmpty()) {
    %>
        <div class="alert alert-info">
            <i class="fa fa-info-circle"></i> No tienes reservas realizadas.
            <a href="index.jsp" class="alert-link">Buscar habitaciones</a>
        </div>
    <%
        } else {
    %>
        <div class="table-responsive">
            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>#</th>
                        <th>Habitacion</th>
                        <th>Fecha Ingreso</th>
                        <th>Fecha Salida</th>
                        <th>Precio Total</th>
                        <th>Metodo Pago</th>
                        <th>Estado</th>
                        <th>Comprobante</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        int i = 1;
                        for (Map<String, String> r : reservas) {
                            String estado = r.get("estado");
                            String badgeEstado = "badge-" + estado.toLowerCase();
                    %>
                    <tr>
                        <td><%= i++ %></td>
                        <td><%= r.get("habitacion") %></td>
                        <td><%= r.get("fechaIngreso") %></td>
                        <td><%= r.get("fechaSalida") %></td>
                        <td>S/. <%= r.get("precio") %></td>
                        <td><%= r.get("metodoPago") != null ? r.get("metodoPago") : "Sin definir" %></td>
                        <td><span class="badge <%= badgeEstado %>"><%= estado %></span></td>
                        <td>
                            <% if (estado.equals("CONFIRMADA") || estado.equals("COMPLETADA")) { %>
                                <a href="comprobante_pago.jsp?idReserva=<%= r.get("id") %>" 
                                   class="btn btn-primary btn-sm" target="_blank">
                                    <i class="fa fa-print"></i> Ver
                                </a>
                            <% } else { %>
                                <span class="text-muted">---</span>
                            <% } %>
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

    <div class="mt-3">
        <a href="usuario.jsp" class="btn btn-dark">
            <i class="fa fa-arrow-left"></i> Volver al Panel
        </a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>