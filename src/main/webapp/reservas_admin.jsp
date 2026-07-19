<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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
    <title>Gestionar Reservas | Admin</title>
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
        .estado-pendiente { color: #f59e0b; font-weight: bold; }
        .estado-confirmada { color: #10b981; font-weight: bold; }
        .estado-cancelada { color: #ef4444; font-weight: bold; }
        .estado-completada { color: #3b82f6; font-weight: bold; }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center">🏨 Admin Hotel</h3>
    <a href="admin.jsp"><i class="fa fa-chart-line"></i> Dashboard</a>
    <a href="HabitacionesAdminServlet"><i class="fa fa-bed"></i> Habitaciones</a>
    <a href="ListarReservasServlet" class="active"><i class="fa fa-calendar-check"></i> Reservas</a>
    <a href="ListarUsuariosServlet"><i class="fa fa-users"></i> Usuarios</a>
    <a href="LogoutServlet"><i class="fa fa-right-from-bracket"></i> Cerrar Sesión</a>
</div>

<div class="content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="fa fa-calendar-check"></i> Gestión de Reservas</h2>
        <a href="admin.jsp" class="btn btn-dark">
            <i class="fa fa-arrow-left"></i> Volver
        </a>
    </div>

    <c:choose>
        <c:when test="${empty reservas}">
            <div class="alert alert-info">
                <i class="fa fa-info-circle"></i> No hay reservas registradas.
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table table-striped table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Habitación</th>
                            <th>Fecha Ingreso</th>
                            <th>Fecha Salida</th>
                            <th>Precio</th>
                            <th>Método Pago</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="r" items="${reservas}">
                            <tr>
                                <td>${r.id}</td>
                                <td>${r.cliente}</td>
                                <td>${r.habitacion}</td>
                                <td>${r.fechaIngreso}</td>
                                <td>${r.fechaSalida}</td>
                                <td>S/. <fmt:formatNumber value="${r.precio}" pattern="#,##0.00"/></td>
                                <td>${r.metodoPago}</td>
                                <td class="estado-${r.estado.toLowerCase()}">${r.estado}</td>
                                <td>
                                    <c:if test="${r.estado == 'PENDIENTE'}">
                                        <button class="btn btn-sm btn-success" onclick="confirmarReserva(${r.id})">
                                            <i class="fa fa-check"></i>
                                        </button>
                                        <button class="btn btn-sm btn-danger" onclick="cancelarReserva(${r.id})">
                                            <i class="fa fa-times"></i>
                                        </button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script>
    function confirmarReserva(id) {
        if (confirm("¿Confirmar esta reserva?")) {
            window.location.href = "ConfirmarReservaServlet?id=" + id;
        }
    }
    
    function cancelarReserva(id) {
        if (confirm("¿Cancelar esta reserva?")) {
            window.location.href = "CancelarReservaAdminServlet?id=" + id;
        }
    }
</script>

</body>
</html>